#!/usr/bin/env python3
"""check_symbols.py <macho-file> <symbol> [<symbol>...]

Parses a thin or fat Mach-O (or an .ipa: Payload/jinsb.app/jinsb) and checks that every listed symbol
name is present in the symbol table of at least one arm64 slice. Used by CI to verify that the tweak
sources (OverlayHUD, EspDemo) were generated and linked into the app.
"""
import struct
import sys
import zipfile


def slices(data):
    magic, nfat = struct.unpack_from(">II", data, 0)
    if magic in (0xCAFEBABE, 0xCAFEBABF):
        for i in range(nfat):
            _, _, off, size, _ = struct.unpack_from(">IIIII", data, 8 + 20 * i)
            yield data[off:off + size]
    elif struct.unpack_from("<I", data, 0)[0] == 0xFEEDFACF:
        yield data
    else:
        raise SystemExit("not a Mach-O or fat Mach-O: magic 0x%08x" % magic)


def symbols(sl):
    magic, _, _, _, ncmds, _, _, _ = struct.unpack_from("<IIIIIIII", sl, 0)
    if magic != 0xFEEDFACF:
        return set()
    cur = 32
    names = set()
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", sl, cur)
        if cmd == 0x2:  # LC_SYMTAB
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", sl, cur + 8)
            for k in range(nsyms):
                n_strx, _, _, _, _ = struct.unpack_from("<IBBHQ", sl, symoff + 16 * k)
                if not n_strx:
                    continue
                end = sl.find(b"\x00", stroff + n_strx)
                if end > 0:
                    names.add(sl[stroff + n_strx:end].decode("latin1"))
        cur += cmdsize
    return names


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    path = sys.argv[1]
    wanted = sys.argv[2:]
    if path.endswith(".ipa"):
        data = zipfile.ZipFile(path).read("Payload/jinsb.app/jinsb")
    else:
        data = open(path, "rb").read()
    found = set()
    count = 0
    for sl in slices(data):
        count += 1
        found |= symbols(sl)
    missing = [w for w in wanted if w not in found]
    print("Mach-O slices checked: %d; symbols present: %s" % (count, sorted(w for w in wanted if w in found)))
    if missing:
        print("MISSING symbols: %s" % missing)
        return 1
    print("SYMBOL CHECK OK")
    return 0


if __name__ == "__main__":
    sys.exit(main())
