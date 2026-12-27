"""Tests for the read-only H2C probe.

The fake printer's messages follow community reports of Bambu's MQTT format.
Passing these tests says nothing about how a real H2C behaves.
"""
import json
import pathlib
import shutil
import socket
import ssl
import subprocess
import sys
import tempfile
import threading
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))

import mqtt  # noqa: E402
import printer  # noqa: E402
import probe  # noqa: E402

SERIAL = "FAKE0000000001"
CODE = "12345678"
REPORT = f"device/{SERIAL}/report"


def publish_packet(topic, payload):
    name = topic.encode()
    body = len(name).to_bytes(2, "big") + name + payload
    return b"\x30" + mqtt.encode_length(len(body)) + body


def read_exact(conn, count):
    data = b""
    while len(data) < count:
        chunk = conn.recv(count - len(data))
        if not chunk:
            raise ConnectionError("closed")
        data += chunk
    return data


def read_packet(conn):
    first = read_exact(conn, 1)[0]
    length, shift = 0, 0
    while True:
        byte = read_exact(conn, 1)[0]
        length |= (byte & 0x7F) << shift
        shift += 7
        if not byte & 0x80:
            break
    return first, read_exact(conn, length)


def serve(conn, reports, seen, connack=b"\x20\x02\x00\x00"):
    """Play the printer: accept, acknowledge the subscription, send reports."""
    try:
        seen.append(read_packet(conn))
        conn.sendall(connack)
        seen.append(read_packet(conn))
        conn.sendall(b"\x90\x03\x00\x01\x00")
        for report in reports:
            conn.sendall(publish_packet(REPORT, json.dumps(report).encode()))
        while True:
            seen.append(read_packet(conn))
    except (ConnectionError, OSError):
        pass
    finally:
        conn.close()


def fake_link(reports, **kwargs):
    ours, theirs = socket.socketpair()
    seen = []
    thread = threading.Thread(target=serve, args=(theirs, reports, seen), kwargs=kwargs, daemon=True)
    thread.start()
    return ours, seen, thread


class MqttTest(unittest.TestCase):
    def test_length_encoding_follows_the_standard(self):
        self.assertEqual(mqtt.encode_length(0), b"\x00")
        self.assertEqual(mqtt.encode_length(127), b"\x7f")
        self.assertEqual(mqtt.encode_length(128), b"\x80\x01")
        self.assertEqual(mqtt.encode_length(16384), b"\x80\x80\x01")

    def test_receives_reports_after_subscribing(self):
        sock, seen, thread = fake_link([{"print": {"layer_num": 1}}, {"print": {"layer_num": 2}}])
        client = mqtt.Client(sock)
        client.connect("bblp", CODE)
        client.subscribe(REPORT)
        messages = client.messages()
        got = [json.loads(next(messages)[1])["print"]["layer_num"] for _ in range(2)]
        client.close()
        thread.join(2)
        self.assertEqual(got, [1, 2])
        self.assertIn(CODE.encode(), seen[0][1])

    def test_a_large_report_split_over_many_reads_arrives_whole(self):
        sock, _, _ = fake_link([{"print": {"blob": "x" * 200_000}}])
        client = mqtt.Client(sock)
        client.connect("bblp", CODE)
        client.subscribe(REPORT)
        payload = next(client.messages())[1]
        client.close()
        self.assertEqual(len(json.loads(payload)["print"]["blob"]), 200_000)

    def test_a_wrong_access_code_is_reported(self):
        sock, _, _ = fake_link([], connack=b"\x20\x02\x00\x05")
        with self.assertRaisesRegex(mqtt.MqttError, "access code"):
            mqtt.Client(sock).connect("bblp", "wrong")
        sock.close()

    def test_pings_when_the_printer_is_quiet_and_gives_up_if_it_stays_quiet(self):
        sock, seen, thread = fake_link([])
        client = mqtt.Client(sock, keepalive=0.2)
        client.connect("bblp", CODE)
        client.subscribe(REPORT)
        with self.assertRaisesRegex(mqtt.MqttError, "no reply"):
            next(client.messages())
        client.close()
        thread.join(2)
        self.assertIn((0xC0, b""), seen)


class StatusTest(unittest.TestCase):
    def test_later_partial_reports_are_merged(self):
        status = printer.Status()
        status.update({"print": {"layer_num": 38, "total_layer_num": 192, "nozzle_temper": 219.6,
                                 "nozzle_target_temper": 220, "cooling_fan_speed": "9"}})
        status.update({"print": {"layer_num": 39}})
        line = status.summary()
        for part in ("layer 39 of 192", "nozzle 219.6/220", "part fan 60%", "bed ?"):
            self.assertIn(part, line)

    def test_redaction_removes_anything_that_identifies_the_printer(self):
        report = {"print": {"layer_num": 3, "sn": "AMS123", "net": {"info": [{"ip": 3232235777}]},
                            "note": f"from {SERIAL} with {CODE}", "ams": [{"tray_uuid": "ABCDEF"}]}}
        text = json.dumps(printer.redact(report, [SERIAL, CODE]))
        for secret in ("AMS123", "3232235777", SERIAL, CODE, "ABCDEF"):
            self.assertNotIn(secret, text)
        self.assertEqual(printer.redact(report, [])["print"]["layer_num"], 3)

    def test_redaction_removes_what_was_being_printed(self):
        report = {"print": {"subtask_name": "Gift for Sam", "gcode_file": "/data/Gift for Sam.gcode",
                            "project_id": "111", "profile_id": "222", "task_id": "333",
                            "subtask_id": "444", "design_id": "555", "model_id": "666", "job_id": "777"}}
        text = json.dumps(printer.redact(report, []))
        for private in ("Sam", "111", "222", "333", "444", "555", "666", "777"):
            self.assertNotIn(private, text)


class PinTest(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.store = pathlib.Path(self.dir.name) / "printers.json"

    def tearDown(self):
        self.dir.cleanup()

    def test_first_certificate_is_saved_and_a_different_one_refused(self):
        self.assertEqual(printer.check_pin(self.store, SERIAL, b"cert one"), "saved")
        self.assertEqual(printer.check_pin(self.store, SERIAL, b"cert one"), "matched")
        with self.assertRaisesRegex(printer.CertificateChanged, "different"):
            printer.check_pin(self.store, SERIAL, b"cert two")


class CommandLineTest(unittest.TestCase):
    def test_help_does_not_wait_for_the_access_code(self):
        script = pathlib.Path(probe.__file__)
        done = subprocess.run([sys.executable, str(script), "--help"], capture_output=True, text=True,
                              stdin=subprocess.DEVNULL, timeout=20,
                              creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
        self.assertEqual(done.returncode, 0)
        self.assertIn("--serial", done.stdout)


@unittest.skipUnless(shutil.which("openssl"), "openssl makes the throwaway test certificate")
class ProbeOverTlsTest(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.root = pathlib.Path(self.dir.name)
        self.seen = []
        self.context = self.make_context("a")
        self.server = socket.create_server(("127.0.0.1", 0))
        self.port = self.server.getsockname()[1]
        threading.Thread(target=self.accept, daemon=True).start()

    def tearDown(self):
        self.server.close()
        self.dir.cleanup()

    def make_context(self, name):
        key, cert = self.root / f"{name}.key", self.root / f"{name}.crt"
        subprocess.run(["openssl", "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-days", "1",
                        "-subj", "/CN=fake", "-keyout", str(key), "-out", str(cert)],
                       check=True, capture_output=True)
        context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        context.load_cert_chain(cert, key)
        return context

    def accept(self):
        while True:
            try:
                conn, _ = self.server.accept()
                secured = self.context.wrap_socket(conn, server_side=True)
            except (ssl.SSLError, ConnectionError):
                continue
            except OSError:
                return
            serve(secured, [{"print": {"layer_num": 5, "total_layer_num": 9}}], self.seen)

    def run_probe(self, *extra):
        lines = []
        probe.run(["--host", "127.0.0.1", "--port", str(self.port), "--serial", SERIAL,
                   "--pins", str(self.root / "pins.json"), "--count", "1", *extra],
                  access_code=CODE, out=lines.append)
        return "\n".join(lines)

    def test_shows_status_saves_redacted_messages_and_sends_no_commands(self):
        saved = self.root / "messages.jsonl"
        text = self.run_probe("--save", str(saved))
        self.assertIn("layer 5 of 9", text)
        self.assertNotIn(CODE, saved.read_text())
        self.assertNotIn(SERIAL, saved.read_text())
        self.assertFalse([p for p in self.seen if p[0] >> 4 == 3], "the probe published something")

    def test_asking_for_full_status_sends_only_that_request(self):
        self.run_probe("--ask-full-status")
        published = [body for first, body in self.seen if first >> 4 == 3]
        self.assertEqual(len(published), 1)
        self.assertIn(b'"pushall"', published[0])

    def test_a_changed_certificate_stops_before_the_access_code_is_sent(self):
        self.run_probe()
        self.context = self.make_context("b")
        self.seen.clear()
        with self.assertRaises(printer.CertificateChanged):
            self.run_probe()
        self.assertEqual(self.seen, [])


if __name__ == "__main__":
    unittest.main()
