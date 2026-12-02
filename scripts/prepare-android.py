#!/usr/bin/env python3
"""Verify public release inputs and materialize a source-free Android publication."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import re
from urllib.request import urlopen
import zipfile

# JitPack's default build image ships Python 3.5: no f-strings, and json.loads needs str.

ROOT = Path(__file__).resolve().parents[1]
BASE_MODULES = {"shared-foundation", "observability-contract", "observability-core", "observability-api"}
TRANSPORT_MODULES = BASE_MODULES | {"observability-transport-ws"}
# Protobuf-enabled releases add observability-proto (transport-ws depends on it).
MODULES = TRANSPORT_MODULES | {"observability-proto"}
COORDINATE = re.compile(r"[A-Za-z0-9_.-]+")


def validate_bundle(data, release):
    if hashlib.sha256(data).hexdigest() != release["sha256"]:
        raise ValueError("Android bundle SHA-256 mismatch")
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        metadata = json.loads(archive.read("publication.json").decode("utf-8"))
        names = [m["name"] for m in metadata["modules"]]
        module_names = set(names)
        if module_names not in (BASE_MODULES, TRANSPORT_MODULES, MODULES) or len(names) != len(module_names):
            raise ValueError("Expected complete Android modules (four legacy, five with transport or six with proto)")
        expected = {"publication.json"} | {"{}.aar".format(name) for name in module_names}
        if len(archive.namelist()) != len(expected) or set(archive.namelist()) != expected:
            raise ValueError("Unexpected Android bundle entries")
        if metadata["schema_version"] != 1 or metadata["version"] != release["version"] or metadata["source_commit"] != release["source_commit"]:
            raise ValueError("Android bundle provenance mismatch")
        for module in metadata["modules"]:
            if module["file"] != "{}.aar".format(module["name"]):
                raise ValueError("Invalid AAR filename")
            aar = archive.read(module["file"])
            if hashlib.sha256(aar).hexdigest() != module["sha256"]:
                raise ValueError("AAR SHA-256 mismatch")
            with zipfile.ZipFile(io.BytesIO(aar)) as contents:
                if "classes.jar" not in contents.namelist() or contents.testzip():
                    raise ValueError("Invalid AAR")
            for dep in module["dependencies"]:
                if dep["scope"] not in ("compile", "runtime"):
                    raise ValueError("Invalid dependency scope")
                if "module" in dep:
                    if dep["module"] not in module_names or dep["module"] == module["name"]:
                        raise ValueError("Invalid internal dependency")
                elif not all(COORDINATE.fullmatch(dep[k]) for k in ("group", "artifact", "version")):
                    raise ValueError("Expected exact external dependency coordinates")
                for rule in dep.get("exclusions", []):
                    if not all(rule[k] == "*" or COORDINATE.fullmatch(rule[k]) for k in ("group", "artifact")):
                        raise ValueError("Invalid dependency exclusion")
        return {name: archive.read(name) for name in expected}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate-dir", type=Path, help="Local validation only: read private CI candidate instead of a public release")
    args = parser.parse_args()
    if args.candidate_dir:
        manifest = json.loads((args.candidate_dir / "artifacts.json").read_text())
        name = "telnyx-observability-android-{}.zip".format(manifest["version"])
        asset = next(a for a in manifest["artifacts"] if a["name"] == name)
        release = {"version": manifest["version"], "source_commit": manifest["source_commit"], "sha256": asset["sha256"]}
        data = (args.candidate_dir / name).read_bytes()
    else:
        config = ROOT / "android-release.json"
        if not config.exists():
            raise SystemExit("No Android publication release configured. Existing 0.1.0 is API-only; a new approved candidate/release is required.")
        release = json.loads(config.read_text())
        if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", release["version"]):
            raise ValueError("Invalid binary release version")
        url = "https://github.com/team-telnyx/telnyx-shared-module/releases/download/{0}/telnyx-observability-android-{0}.zip".format(release["version"])
        with urlopen(url, timeout=120) as response:
            data = response.read()
    files = validate_bundle(data, release)
    target = ROOT / "incoming/android"
    target.mkdir(parents=True, exist_ok=True)
    for name, data in files.items():
        (target / name).write_bytes(data)
    print("Verified {} Android modules from {}".format(len(files) - 1, release["source_commit"]))


if __name__ == "__main__":
    main()
