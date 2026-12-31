#!/bin/zsh
# make_unsigned_ipa.sh <built .app> <output folder> [ipa name]
#
# Packs an unsigned, fat (arm64e + arm64e.x1) IPA from an unsigned arm64e build (build.sh / xcodebuild
# CODE_SIGNING_ALLOWED=NO). Like make_fat.sh, the executable gets two slices: arm64e (subtype 2) and arm64e.x1
# (subtype 12, for iPhones whose system binaries are arm64e.x1 such as iPhone 18 / iPhone Duo). No signing is done
# here: the owner signs the IPA with a tool that keeps both arm64e slices, then installs it directly (no
# LiveContainer). Added for the mcp-overlay branch (same script as the feasibility branch).
set -e
APP=${1:?usage: make_unsigned_ipa.sh <built .app> <output folder> [ipa name]}
OUT=${2:?usage: make_unsigned_ipa.sh <built .app> <output folder> [ipa name]}
IPA=${3:-jinsb-mcp-overlay-unsigned.ipa}
NAME=$(basename "$APP" .app)
OUT=$(cd "$OUT" 2>/dev/null && pwd || { mkdir -p "$OUT" && cd "$OUT" && pwd; })

rm -rf "$OUT/Payload" "$OUT/$IPA" "$OUT/$IPA.sha256"
mkdir -p "$OUT/Payload"
cp -R "$APP" "$OUT/Payload/"
X="$OUT/Payload/$NAME.app"

codesign --remove-signature "$X/$NAME" 2>/dev/null || true
cp "$X/$NAME" "$OUT/$NAME.arm64e"
cp "$X/$NAME" "$OUT/$NAME.x1"

python3 - "$OUT/$NAME.x1" <<'PY'
import struct, sys
p = sys.argv[1]
d = bytearray(open(p, 'rb').read())
magic, cputype, cpusubtype = struct.unpack_from('<III', d, 0)
assert magic == 0xfeedfacf, 'not a thin 64-bit Mach-O: 0x%x' % magic
assert cputype == 0x0100000c, 'not arm64: cputype 0x%x' % cputype
assert cpusubtype & 0xffffff == 2, 'not arm64e: cpusubtype %d' % (cpusubtype & 0xffffff)
struct.pack_into('<I', d, 8, (cpusubtype & 0xff000000) | 12)
open(p, 'wb').write(d)
PY

lipo -create "$OUT/$NAME.arm64e" "$OUT/$NAME.x1" -output "$X/$NAME"
rm -f "$OUT/$NAME.arm64e" "$OUT/$NAME.x1"

echo "lipo -archs: $(lipo -archs "$X/$NAME")"
lipo -detailed_info "$X/$NAME"

python3 - "$X/$NAME" <<'PY'
import struct, sys
p = sys.argv[1]
d = open(p, 'rb').read()
magic, nfat = struct.unpack_from('>II', d, 0)
assert magic in (0xcafebabe, 0xcafebabf), 'not a fat Mach-O: 0x%x' % magic
subtypes = []
for i in range(nfat):
    cputype, cpusubtype = struct.unpack_from('>II', d, 8 + 20 * i)
    if cputype == 0x0100000c:
        subtypes.append(cpusubtype & 0xffffff)
print('fat arm64 slices, cpusubtypes:', subtypes)
assert 2 in subtypes, 'the fat binary has no arm64e (subtype 2) slice'
assert 12 in subtypes, 'the fat binary has no arm64e.x1 (subtype 12) slice'
PY

(cd "$OUT" && zip -qry "$IPA" Payload)
rm -rf "$OUT/Payload"

cd "$OUT"
shasum -a 256 "$IPA" | tee "$IPA.sha256"
ls -lh "$IPA"
