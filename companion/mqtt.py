"""The small part of MQTT 3.1.1 the companion needs: connect, subscribe, publish, ping."""
import socket
import time
from collections.abc import Iterator

MAX_PACKET = 2 * 1024 * 1024  # a full printer status is far smaller

_REFUSALS = {4: "bad user name or access code", 5: "not authorised: check the access code"}


class MqttError(Exception):
    pass


def encode_length(length: int) -> bytes:
    out = bytearray()
    while True:
        length, byte = divmod(length, 128)
        out.append(byte | (0x80 if length else 0))
        if not length:
            return bytes(out)


def _text(value: str) -> bytes:
    data = value.encode()
    return len(data).to_bytes(2, "big") + data


class Client:
    """Runs over a socket that is already connected (and, for a printer, secured)."""

    def __init__(self, sock: socket.socket, keepalive: float = 30.0) -> None:
        self._sock = sock
        self._keepalive = keepalive
        self._buffer = bytearray()
        self._waiting: list[tuple[str, bytes]] = []
        self._last_heard = time.monotonic()
        sock.settimeout(keepalive / 2)

    def connect(self, user: str, password: str, client_id: str = "gcode-companion") -> None:
        flags = 0x80 | 0x40 | 0x02  # user name, password, clean session
        keepalive = max(1, int(self._keepalive))
        body = (_text("MQTT") + bytes([4, flags]) + keepalive.to_bytes(2, "big")
                + _text(client_id) + _text(user) + _text(password))
        self._send(0x10, body)
        reply = self._expect(0x20)
        if len(reply) < 2 or reply[1]:
            code = reply[1] if len(reply) > 1 else None
            raise MqttError(_REFUSALS.get(code, f"connection refused (code {code})"))

    def subscribe(self, topic: str) -> None:
        self._send(0x82, (1).to_bytes(2, "big") + _text(topic) + b"\x00")
        reply = self._expect(0x90)
        if reply[-1:] == b"\x80":
            raise MqttError(f"the printer refused the subscription to {topic}")

    def publish(self, topic: str, payload: bytes) -> None:
        self._send(0x30, _text(topic) + payload)

    def messages(self) -> Iterator[tuple[str, bytes]]:
        while True:
            while self._waiting:
                yield self._waiting.pop(0)
            kind, body = self._read_packet()
            if kind & 0xF0 == 0x30:
                yield self._parse_publish(body)

    def close(self) -> None:
        try:
            self._send(0xE0, b"")
        except OSError:
            pass
        self._sock.close()

    def _send(self, first: int, body: bytes) -> None:
        self._sock.sendall(bytes([first]) + encode_length(len(body)) + body)

    @staticmethod
    def _parse_publish(body: bytes) -> tuple[str, bytes]:
        end = 2 + int.from_bytes(body[:2], "big")
        return body[2:end].decode(errors="replace"), body[end:]

    def _expect(self, kind: int) -> bytes:
        while True:
            first, body = self._read_packet()
            if first & 0xF0 == kind:
                return body
            if first & 0xF0 == 0x30:  # a report that arrived early
                self._waiting.append(self._parse_publish(body))

    def _take_packet(self) -> tuple[int, bytes] | None:
        length, shift = 0, 0
        for index in range(1, 5):
            if index >= len(self._buffer):
                return None
            byte = self._buffer[index]
            length |= (byte & 0x7F) << shift
            shift += 7
            if not byte & 0x80:
                break
        else:
            raise MqttError("malformed packet length")
        if length > MAX_PACKET:
            raise MqttError("packet too large")
        start = index + 1
        if len(self._buffer) < start + length:
            return None
        packet = self._buffer[0], bytes(self._buffer[start:start + length])
        del self._buffer[:start + length]
        return packet

    def _read_packet(self) -> tuple[int, bytes]:
        while True:
            packet = self._take_packet()
            if packet:
                return packet
            try:
                chunk = self._sock.recv(65536)
            except TimeoutError:
                if time.monotonic() - self._last_heard > self._keepalive * 1.5:
                    raise MqttError("no reply from the printer") from None
                self._send(0xC0, b"")
                continue
            if not chunk:
                raise MqttError("the printer closed the connection")
            self._last_heard = time.monotonic()
            self._buffer += chunk
