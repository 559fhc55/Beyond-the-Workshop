#!/usr/bin/env python3
"""Validate the Beyond the Workshop mod audit CSV.

This checks metadata completeness only. It does not download mods, verify
upstream compatibility, inspect JARs, or grant redistribution rights.
"""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "pack" / "mod-catalog.csv"
REQUIRED = {
    "id", "name", "project_url", "file_url", "file_version",
    "minecraft_version", "loader", "loader_version", "side",
    "required_dependencies", "license", "redistribution", "sha256",
    "status", "test_notes",
}
STATUSES = {"candidate", "reviewed", "tested", "accepted", "blocked"}
SIDES = {"client", "server", "both", "unknown"}
HEX64 = re.compile(r"^[0-9a-fA-F]{64}$")
URL_PREFIX = "https://"


def main() -> int:
    if not CATALOG.exists():
        print(f"ERROR: catalog not found: {CATALOG}")
        return 2

    errors: list[str] = []
    with CATALOG.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        headers = set(reader.fieldnames or [])
        missing = sorted(REQUIRED - headers)
        if missing:
            print("ERROR: missing columns: " + ", ".join(missing))
            return 2
        rows = list(reader)

    seen: set[str] = set()
    for line, row in enumerate(rows, start=2):
        item = (row.get("id") or "").strip()
        prefix = f"line {line}"
        if not item:
            errors.append(f"{prefix}: id is required")
            continue
        if item in seen:
            errors.append(f"{prefix}: duplicate id {item!r}")
        seen.add(item)

        for field in ("name", "project_url", "file_url", "file_version",
                      "minecraft_version", "loader", "loader_version",
                      "side", "license", "redistribution", "status"):
            if not (row.get(field) or "").strip():
                errors.append(f"{prefix} ({item}): {field} is required")

        for field in ("project_url", "file_url"):
            value = (row.get(field) or "").strip()
            if value and (not value.startswith(URL_PREFIX) or any(ch.isspace() for ch in value)):
                errors.append(f"{prefix} ({item}): {field} must be an https URL")

        side = (row.get("side") or "").strip().lower()
        if side and side not in SIDES:
            errors.append(f"{prefix} ({item}): side must be client, server, both, or unknown")

        status = (row.get("status") or "").strip().lower()
        if status and status not in STATUSES:
            errors.append(f"{prefix} ({item}): unknown status {status!r}")

        mc = (row.get("minecraft_version") or "").strip()
        if mc and mc != "1.21.1":
            errors.append(f"{prefix} ({item}): expected Minecraft 1.21.1, got {mc}")

        loader = (row.get("loader") or "").strip().lower()
        if loader and loader != "neoforge":
            errors.append(f"{prefix} ({item}): loader must be neoforge")

        digest = (row.get("sha256") or "").strip()
        if status in {"reviewed", "tested", "accepted"} and not HEX64.fullmatch(digest):
            errors.append(f"{prefix} ({item}): reviewed/tested/accepted entries require a 64-character SHA-256")

        if status == "accepted":
            if side == "unknown":
                errors.append(f"{prefix} ({item}): accepted entries cannot have unknown runtime side")
            if (row.get("redistribution") or "").strip().lower() not in {
                "allowed", "platform-download", "permission-granted"
            }:
                errors.append(f"{prefix} ({item}): accepted entries require an explicit permitted distribution method")
            if not (row.get("test_notes") or "").strip():
                errors.append(f"{prefix} ({item}): accepted entries require test notes")

    if errors:
        print("Mod catalog validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1

    print(f"Mod catalog metadata check passed: {len(rows)} entries.")
    if not rows:
        print("NOTE: no mods are approved yet; this is an empty starter catalog.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
