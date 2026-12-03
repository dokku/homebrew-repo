#!/usr/bin/env python3
"""Point a formula at a release tag and refresh its checksums.

Usage: update-formula.py <formula path> <release tag>
"""

import hashlib
import re
import sys
import urllib.request

VERSION = re.compile(r'^(\s*version ")[^"]+(")', re.MULTILINE)
URL_TAG = re.compile(r'(url "[^"]*(?:/releases/download/|/archive/))[^/"]+?(/[^"]*"|\.tar\.gz")')
DOWNLOAD = re.compile(r'(url "([^"]+)"\s*\n\s*sha256 ")[0-9a-fA-F]+(")')


def sha256(url):
    digest = hashlib.sha256()
    with urllib.request.urlopen(url) as response:
        while chunk := response.read(1024 * 1024):
            digest.update(chunk)
    return digest.hexdigest()


def main():
    path, tag = sys.argv[1:]
    version = tag.removeprefix("v")

    with open(path) as f:
        original = f.read()

    # Formulas either interpolate a version stanza into their URLs or hardcode
    # the release tag in each URL.
    if VERSION.search(original):
        content = VERSION.sub(lambda m: f"{m[1]}{version}{m[2]}", original, count=1)
    else:
        content, count = URL_TAG.subn(lambda m: f"{m[1]}{tag}{m[2]}", original)
        if count == 0:
            raise SystemExit(f"no release url found in {path}")

    if content == original:
        print(f"{path} is already at {tag}")
        return

    content, count = DOWNLOAD.subn(
        lambda m: f"{m[1]}{sha256(m[2].replace('#{version}', version))}{m[3]}",
        content,
    )
    if count == 0:
        raise SystemExit(f"no sha256 found in {path}")

    with open(path, "w") as f:
        f.write(content)
    print(f"updated {path} to {tag}")


if __name__ == "__main__":
    main()
