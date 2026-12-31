#!/usr/bin/env python3
"""The iPad's app icon, made from upstream's app icon (resources/lynx_badge.png, the logo by w3teal).

    python ipad/tools/make_icon.py          # writes ipad/resources/Images.xcassets/AppIcon.appiconset/icon-1024.png
    python ipad/tools/make_icon.py --check  # is it up to date?

iPadOS cuts the corners itself and wants an opaque square, so the tile's colour goes on to the edges and the tile's thin
border line goes away. The mark in the middle is upstream's, pixel for pixel. Standard library only.
"""
import pathlib
import struct
import sys
import zlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
SOURCE = ROOT / "resources/lynx_badge.png"
TARGET = ROOT / "ipad/resources/Images.xcassets/AppIcon.appiconset/icon-1024.png"
SIZE = 1024
TILE = bytes((27, 29, 34))  # upstream's tile, #1b1d22
MARK_RADIUS = 400  # the mark ends 341 px from the centre, the tile's border begins at 507 px


def read_rgba(path):
    """The rows of an 8-bit RGBA PNG without interlacing, which is how upstream's tools write it."""
    data = path.read_bytes()
    at, packed = 8, b""
    while at < len(data):
        length, kind = struct.unpack(">I4s", data[at:at + 8])
        if kind == b"IHDR" and data[at + 8:at + 8 + length] != struct.pack(">IIBBBBB", SIZE, SIZE, 8, 6, 0, 0, 0):
            sys.exit(f"{path} is not a {SIZE} x {SIZE} RGBA picture")
        if kind == b"IDAT":
            packed += data[at + 8:at + 8 + length]
        at += length + 12
    raw, stride = zlib.decompress(packed), SIZE * 4
    rows, above = [], bytearray(stride)
    for y in range(SIZE):
        start = y * (stride + 1)
        kind, row = raw[start], bytearray(raw[start + 1:start + 1 + stride])
        for i in range(stride):
            left = row[i - 4] if i >= 4 else 0
            corner = above[i - 4] if i >= 4 else 0
            if kind == 1:
                row[i] = (row[i] + left) & 255
            elif kind == 2:
                row[i] = (row[i] + above[i]) & 255
            elif kind == 3:
                row[i] = (row[i] + (left + above[i]) // 2) & 255
            elif kind == 4:
                guess = left + above[i] - corner
                a, b, c = abs(guess - left), abs(guess - above[i]), abs(guess - corner)
                row[i] = (row[i] + (left if a <= b and a <= c else above[i] if b <= c else corner)) & 255
        rows.append(row)
        above = row
    return rows


def make():
    rows = read_rgba(SOURCE)
    middle, raw = SIZE / 2, bytearray()
    for y, row in enumerate(rows):
        raw.append(0)
        for x in range(SIZE):
            inside = (x + 0.5 - middle) ** 2 + (y + 0.5 - middle) ** 2 < MARK_RADIUS ** 2
            if inside and row[x * 4 + 3] != 255:
                sys.exit(f"{SOURCE} is not opaque around the mark")
            raw += row[x * 4:x * 4 + 3] if inside else TILE

    def chunk(kind, body):
        return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body))

    return raw, (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", SIZE, SIZE, 8, 2, 0, 0, 0))
                 + chunk(b"sRGB", b"\0") + chunk(b"IDAT", zlib.compress(bytes(raw), 9)) + chunk(b"IEND", b""))


def pixels(png):
    """The unpacked picture of a file written by make(), so that --check does not depend on the zlib version."""
    start = png.index(b"IDAT")
    length = struct.unpack(">I", png[start - 4:start])[0]
    return zlib.decompress(png[start + 4:start + 4 + length])


def main(argv):
    if argv not in ([], ["--check"]):
        print(__doc__, file=sys.stderr)
        return 2
    raw, png = make()
    if argv:
        good = TARGET.exists() and pixels(TARGET.read_bytes()) == raw
        print("iPad icon: " + ("OK" if good else "out of date, run ipad/tools/make_icon.py"))
        return 0 if good else 1
    TARGET.parent.mkdir(parents=True, exist_ok=True)
    TARGET.write_bytes(png)
    print(f"{TARGET.relative_to(ROOT).as_posix()}: {len(png)} bytes")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
