"""What is specific to the printer: its certificate, its status reports and their private parts."""
import hashlib
import json
import pathlib
import socket
import ssl
from typing import Any

PORT = 8883
USER = "bblp"

_PRIVATE_KEYS = {"sn", "serial", "dev_id", "tag_uid", "tray_uuid", "ip", "mac", "url", "ssid",
                 "access_code", "user_id",
                 # what was being printed
                 "subtask_name", "gcode_file", "project_id", "profile_id", "task_id", "subtask_id",
                 "design_id", "model_id", "job_id"}


class CertificateChanged(Exception):
    pass


def check_pin(store: pathlib.Path, serial: str, certificate: bytes) -> str:
    """Remember a printer's certificate the first time; refuse any other afterwards."""
    pins = json.loads(store.read_text()) if store.exists() else {}
    fingerprint = hashlib.sha256(certificate).hexdigest()
    if serial not in pins:
        store.parent.mkdir(parents=True, exist_ok=True)
        store.write_text(json.dumps({**pins, serial: fingerprint}, indent=2))
        return "saved"
    if pins[serial] != fingerprint:
        raise CertificateChanged(
            "The printer presented a different certificate from last time. Another device may be "
            "posing as your printer. If you know the printer changed (for example after a firmware "
            f"update), delete its entry from {store} and try again.")
    return "matched"


def open_secure(host: str, port: int, serial: str, store: pathlib.Path) -> tuple[ssl.SSLSocket, str]:
    """Connect and verify the certificate fingerprint before anything is sent."""
    # The printer signs its own certificate, so the fingerprint is what gets checked.
    context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    context.check_hostname = False
    context.verify_mode = ssl.CERT_NONE
    raw = socket.create_connection((host, port), timeout=10)
    sock = context.wrap_socket(raw)
    try:
        return sock, check_pin(store, serial, sock.getpeercert(binary_form=True))
    except CertificateChanged:
        sock.close()
        raise


def redact(value: Any, secrets: list[str]) -> Any:
    """A copy of a report that is safe to share."""
    if isinstance(value, dict):
        return {k: "<removed>" if k.lower() in _PRIVATE_KEYS else redact(v, secrets)
                for k, v in value.items()}
    if isinstance(value, list):
        return [redact(v, secrets) for v in value]
    if isinstance(value, str):
        for secret in filter(None, secrets):
            value = value.replace(secret, "<removed>")
    return value


class Status:
    """The printer's state, built up from reports that may carry only what changed."""

    def __init__(self) -> None:
        self._fields: dict[str, Any] = {}

    def update(self, report: dict[str, Any]) -> None:
        printed = report.get("print")
        if isinstance(printed, dict):
            self._fields = {**self._fields, **printed}

    def _get(self, key: str) -> Any:
        return self._fields.get(key, "?")

    def _fan(self) -> str:
        try:
            return f"{round(int(self._fields['cooling_fan_speed']) * 100 / 15)}%"  # reported 0-15
        except (KeyError, ValueError, TypeError):
            return "?"

    def summary(self) -> str:
        return (f"{self._get('gcode_state')} | layer {self._get('layer_num')} of {self._get('total_layer_num')}"
                f" | nozzle {self._get('nozzle_temper')}/{self._get('nozzle_target_temper')}"
                f" | bed {self._get('bed_temper')}/{self._get('bed_target_temper')}"
                f" | part fan {self._fan()} | {self._get('mc_remaining_time')} min left")
