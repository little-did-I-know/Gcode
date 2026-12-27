"""Read-only test of an H2C in LAN-only Developer Mode: show what the printer reports.

It sends no commands. With --ask-full-status it sends one request for a full report.
"""
import argparse
import getpass
import json
import os
import pathlib
import sys
from collections.abc import Callable

import mqtt
import printer

DEFAULT_PINS = pathlib.Path.home() / ".gcode-companion" / "printers.json"
FULL_STATUS = json.dumps({"pushing": {"sequence_id": "0", "command": "pushall"}}).encode()


def _arguments(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", required=True, help="the printer's IP address")
    parser.add_argument("--serial", required=True, help="the printer's serial number")
    parser.add_argument("--port", type=int, default=printer.PORT)
    parser.add_argument("--pins", type=pathlib.Path, default=DEFAULT_PINS,
                        help="where the certificate fingerprint is remembered")
    parser.add_argument("--save", type=pathlib.Path, help="save the reports, private parts removed")
    parser.add_argument("--count", type=int, default=0, help="stop after this many reports")
    parser.add_argument("--ask-full-status", action="store_true",
                        help="ask the printer to send everything once")
    return parser.parse_args(argv)


def run(argv: list[str], access_code: str, out: Callable[[str], None] = print) -> None:
    args = _arguments(argv)
    sock, pin = printer.open_secure(args.host, args.port, args.serial, args.pins)
    out("Saved this printer's certificate fingerprint." if pin == "saved"
        else "The certificate matches the saved fingerprint.")
    client = mqtt.Client(sock)
    try:
        client.connect(printer.USER, access_code)
        client.subscribe(f"device/{args.serial}/report")
        if args.ask_full_status:
            client.publish(f"device/{args.serial}/request", FULL_STATUS)
        _follow(client, args, [args.serial, access_code], out)
    finally:
        client.close()


def _follow(client: mqtt.Client, args: argparse.Namespace, secrets: list[str],
            out: Callable[[str], None]) -> None:
    status = printer.Status()
    saved = args.save.open("a", encoding="utf-8") if args.save else None
    try:
        for count, (_, payload) in enumerate(client.messages(), start=1):
            try:
                report = json.loads(payload)
            except ValueError:
                out("Skipped a report that was not JSON.")
                continue
            if not isinstance(report, dict):
                continue
            status.update(report)
            out(status.summary())
            if saved:
                saved.write(json.dumps(printer.redact(report, secrets)) + "\n")
                saved.flush()
            if args.count and count >= args.count:
                return
    finally:
        if saved:
            saved.close()


def main() -> int:
    _arguments(sys.argv[1:])  # so --help and mistakes are answered before the prompt
    code = os.environ.get("H2C_ACCESS_CODE") or getpass.getpass("Printer access code: ")
    try:
        run(sys.argv[1:], code)
    except KeyboardInterrupt:
        return 0
    except (mqtt.MqttError, printer.CertificateChanged, OSError) as error:
        print(f"Stopped: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
