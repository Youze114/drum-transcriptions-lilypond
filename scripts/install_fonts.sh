#!/usr/bin/env bash
#
# install_fonts.sh
#
# Download the fonts used by this project into assets/fonts.
# The layout mirrors the existing directories:
#
#   assets/fonts/
#   ├── bravura/
#   ├── courier_prime/
#   ├── crimson_pro/
#   ├── league_spartan/
#   └── noto_cjk/
#
# Bravura (the SMuFL reference font) is included; Sebastian and Finale
# Maestro are not handled here, see README.md for the esmufl/LilyPond setup.
#
# Usage:
#   ./scripts/install_fonts.sh            # fetch missing fonts
#   ./scripts/install_fonts.sh --force    # re-fetch everything
#   ./scripts/install_fonts.sh --dry-run  # only show what would be fetched
#
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd -- "$SCRIPT_DIR/.." && pwd)
FONTS_DIR="$REPO_ROOT/assets/fonts"

FORCE=0
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: install_fonts.sh [OPTIONS]

Download the fonts used by this repository into assets/fonts/.

Options:
  -f, --force     re-download files even if they already exist
  -n, --dry-run   print what would be downloaded, write nothing
  -h, --help      show this help

The Noto CJK files are large (~90 MB together). Interrupted downloads are
resumed on the next run, so simply re-run the script.
EOF
}

while (($# > 0)); do
  case "$1" in
    -f|--force)   FORCE=1 ;;
    -n|--dry-run) DRY_RUN=1 ;;
    -h|--help)    usage; exit 0 ;;
    *) echo "install_fonts.sh: unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

if command -v curl >/dev/null 2>&1; then
  DOWNLOADER=curl
elif command -v wget >/dev/null 2>&1; then
  DOWNLOADER=wget
else
  echo "install_fonts.sh: curl or wget is required" >&2
  exit 1
fi

BRAVURA_DIR="$FONTS_DIR/bravura"
COURIER_DIR="$FONTS_DIR/courier_prime"
CRIMSON_DIR="$FONTS_DIR/crimson_pro"
LEAGUE_SPARTAN_DIR="$FONTS_DIR/league_spartan"
NOTO_DIR="$FONTS_DIR/noto_cjk"

downloaded=0
skipped=0

download() {
  local url=$1
  local out=$2

  case "$DOWNLOADER" in
    curl)
      local args=(-fL --retry 3 --retry-delay 2 --connect-timeout 20 --progress-bar)
      if [[ -s $out ]]; then
        # Resume a partial download; restart if the server rejects ranges.
        if curl "${args[@]}" --continue-at - -o "$out" "$url"; then
          return 0
        fi
        rm -f "$out"
      fi
      curl "${args[@]}" -o "$out" "$url"
      ;;
    wget)
      if [[ -s $out ]]; then
        if wget -q --show-progress --tries=3 --timeout=20 --continue -O "$out" "$url"; then
          return 0
        fi
        rm -f "$out"
      fi
      wget -q --show-progress --tries=3 --timeout=20 -O "$out" "$url"
      ;;
  esac
}

fetch() {
  local url=$1
  local dest=$2
  local rel=${dest#"$FONTS_DIR"/}
  local tmp="${dest}.part"

  if [[ -s $dest && $FORCE -eq 0 ]]; then
    printf '  skip  %s\n' "$rel"
    skipped=$((skipped + 1))
    return 0
  fi

  printf '  get   %s\n' "$rel"
  if ((DRY_RUN)); then
    return 0
  fi

  download "$url" "$tmp"
  mv -f "$tmp" "$dest"

  if [[ ! -s $dest ]]; then
    echo "install_fonts.sh: $rel is empty after download" >&2
    return 1
  fi

  downloaded=$((downloaded + 1))
}

echo "Downloading fonts into $FONTS_DIR"

mkdir -p "$BRAVURA_DIR" "$COURIER_DIR" "$CRIMSON_DIR" "$LEAGUE_SPARTAN_DIR" "$NOTO_DIR"

# Bravura and BravuraText, the SMuFL fonts (Steinberg, OFL-1.1)
fetch \
  "https://raw.githubusercontent.com/steinbergmedia/bravura/master/redist/otf/Bravura.otf" \
  "$BRAVURA_DIR/Bravura.otf"
fetch \
  "https://raw.githubusercontent.com/steinbergmedia/bravura/master/redist/otf/BravuraText.otf" \
  "$BRAVURA_DIR/BravuraText.otf"

# Courier Prime (Google Fonts)
for style in Regular Bold Italic BoldItalic; do
  fetch \
    "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-$style.ttf" \
    "$COURIER_DIR/CourierPrime-$style.ttf"
done

# Crimson Pro, static weights (Google Fonts upstream). Static builds are used
# because LilyPond cannot select named instances of a variable font.
for weight in Light LightItalic Regular Italic \
              SemiBold SemiBoldItalic Bold BoldItalic; do
  fetch \
    "https://raw.githubusercontent.com/googlefonts/CrimsonPro/master/fonts/ttf/CrimsonPro-$weight.ttf" \
    "$CRIMSON_DIR/CrimsonPro-$weight.ttf"
done

# Noto Sans/Serif CJK, variable OTC (notofonts/noto-cjk)
fetch \
  "https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/Variable/OTC/NotoSansCJK-VF.otf.ttc" \
  "$NOTO_DIR/NotoSansCJK-VF.otf.ttc"
fetch \
  "https://raw.githubusercontent.com/notofonts/noto-cjk/main/Serif/Variable/OTC/NotoSerifCJK-VF.otf.ttc" \
  "$NOTO_DIR/NotoSerifCJK-VF.otf.ttc"

# League Spartan, static weights. LilyPond cannot select named instances of a
# variable font, so use the upstream static builds instead.
for weight in Light Regular Medium SemiBold Bold; do
  fetch \
    "https://raw.githubusercontent.com/googlefonts/league-spartan/master/fonts/ttf/LeagueSpartan-$weight.ttf" \
    "$LEAGUE_SPARTAN_DIR/LeagueSpartan-$weight.ttf"
done

if (( ! DRY_RUN )) && command -v fc-scan >/dev/null 2>&1; then
  echo "Verifying with fc-scan..."
  while IFS= read -r -d '' font; do
    if ! fc-scan --format '%{family}\n' "$font" >/dev/null 2>&1; then
      echo "install_fonts.sh: fc-scan could not read ${font#"$FONTS_DIR"/}" >&2
    fi
  done < <(find "$FONTS_DIR" -type f \
             \( -name '*.ttf' -o -name '*.otf' -o -name '*.ttc' \) -print0)
fi

printf '\nDone: %d downloaded, %d already present.\n' "$downloaded" "$skipped"
if ((DRY_RUN)); then
  echo 'Dry run: nothing was written.'
fi
