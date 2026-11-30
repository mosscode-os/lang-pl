#!/usr/bin/env bash
# Packs the language pack as <id>-<version>.spore.
#   ./build.sh [OUTDIR]      (default: build/)
#   ./build.sh --fonts       first renews assets/font-*.bin from IBM Plex
#                            (needs the mosscode repository next to this one
#                            or one level up, and npx for lv_font_conv)
# Needs the Mosscode SDK like the apps: MOSSCODE_SDK, else sdk/ next to this
# repository or one level up, and the spore tool of the OS.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
RANGE="0x104-0x107,0x118,0x119,0x141-0x144,0x15A,0x15B,0x179-0x17C" # the whole alphabet beyond Latin-1, for names and messages
if [ "${1:-}" = "--fonts" ]; then
    shift
    for d in "$here/../mosscode" "$here/../../mosscode"; do
        if [ -f "$d/tools/lang/make_pack.py" ]; then
            python3 "$d/tools/lang/make_pack.py" "$here" --range "$RANGE" --fonts-only
            break
        fi
    done
fi
SDK=${MOSSCODE_SDK:-}
if [ -z "$SDK" ]; then
    for d in "$here/../sdk" "$here/../../sdk"; do
        if [ -x "$d/tools/pack-app.sh" ]; then
            SDK=$d
            break
        fi
    done
fi
if [ ! -x "$SDK/tools/pack-app.sh" ]; then
    echo "Mosscode SDK not found (clone mosscode-os/sdk next to this repository or set MOSSCODE_SDK)" >&2
    exit 1
fi
"$SDK/tools/pack-app.sh" "$here" "${1:-$here/build}"
