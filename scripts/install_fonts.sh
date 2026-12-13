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
#   ├── league_spartan/
#   ├── noto_cjk/
#   └── unna/
#
# Bravura (the SMuFL reference font) is included; Sebastiano and Finale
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

# GitHub raw downloads are fronted by ghproxy for users in mainland China.
# Set GH_PROXY= to disable the mirror, or point it at another proxy.
GH_PROXY=${GH_PROXY-https://ghproxy.net/}

# Fontsquirrel ships Unna with Light, Regular, Medium, and Bold, plus italics;
# the Google Fonts release only has Regular and Bold. The URL can be overridden
# with a local file if Fontsquirrel's Cloudflare challenge blocks the download.
UNNA_URL=${UNNA_URL-https://www.fontsquirrel.com/fonts/download/unna}
UNNA_STYLES=(Light LightItalic Regular Italic Medium MediumItalic Bold BoldItalic)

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

Environment:
  GH_PROXY        GitHub mirror prefix (default: https://ghproxy.net/)
                  Set GH_PROXY= to download directly from GitHub.
  UNNA_URL        Unna zip URL (default: Fontsquirrel)
                  Use file:///path/to/unna.zip for a local copy.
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
UNNA_DIR="$FONTS_DIR/unna"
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

fetch_unna() {
  local rel="unna"
  local style
  local missing=0

  for style in "${UNNA_STYLES[@]}"; do
    [[ -s "$UNNA_DIR/Unna-$style.otf" ]] || missing=1
  done

  if ((missing == 0 && FORCE == 0)); then
    printf '  skip  %s\n' "$rel"
    skipped=$((skipped + 1))
    return 0
  fi

  printf '  get   %s (Fontsquirrel zip)\n' "$rel"
  if ((DRY_RUN)); then
    return 0
  fi

  local tmp
  tmp=$(mktemp -d)
  local zip="$tmp/unna.zip"

  if ! download "$UNNA_URL" "$zip"; then
    rm -rf "$tmp"
    echo "install_fonts.sh: could not download the Unna zip." >&2
    echo "  Download it manually and place the .otf files in $UNNA_DIR/." >&2
    echo "  Or run: UNNA_URL=file:///path/to/unna.zip $0" >&2
    return 1
  fi

  if command -v unzip >/dev/null 2>&1; then
    unzip -q "$zip" -d "$tmp/unna"
  elif command -v bsdtar >/dev/null 2>&1; then
    mkdir -p "$tmp/unna"
    bsdtar -xf "$zip" -C "$tmp/unna"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -m zipfile -e "$zip" "$tmp/unna"
  else
    rm -rf "$tmp"
    echo "install_fonts.sh: unzip, bsdtar, or python3 is required to extract Unna." >&2
    return 1
  fi

  local found=0
  for style in "${UNNA_STYLES[@]}"; do
    local src
    src=$(find "$tmp/unna" -type f -name "Unna-$style.otf" -print -quit)
    if [[ -n $src ]]; then
      cp -f "$src" "$UNNA_DIR/Unna-$style.otf"
      found=$((found + 1))
    fi
  done

  local license
  license=$(find "$tmp/unna" -type f -iname '*license*' -print -quit)
  if [[ -n $license ]]; then
    cp -f "$license" "$UNNA_DIR/OFL.txt"
  fi

  rm -rf "$tmp"

  if ((found != ${#UNNA_STYLES[@]})); then
    echo "install_fonts.sh: Unna zip did not contain all expected styles." >&2
    return 1
  fi

  downloaded=$((downloaded + 1))
}

echo "Downloading fonts into $FONTS_DIR"

mkdir -p "$BRAVURA_DIR" "$COURIER_DIR" "$UNNA_DIR" "$LEAGUE_SPARTAN_DIR" "$NOTO_DIR"

# Bravura and BravuraText, the SMuFL fonts (Steinberg, OFL-1.1)
fetch \
  "${GH_PROXY}https://raw.githubusercontent.com/steinbergmedia/bravura/master/redist/otf/Bravura.otf" \
  "$BRAVURA_DIR/Bravura.otf"
fetch \
  "${GH_PROXY}https://raw.githubusercontent.com/steinbergmedia/bravura/master/redist/otf/BravuraText.otf" \
  "$BRAVURA_DIR/BravuraText.otf"

# Courier Prime (Google Fonts)
for style in Regular Bold Italic BoldItalic; do
  fetch \
    "${GH_PROXY}https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-$style.ttf" \
    "$COURIER_DIR/CourierPrime-$style.ttf"
done

# Noto Sans/Serif CJK, variable OTC (notofonts/noto-cjk)
fetch \
  "${GH_PROXY}https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/Variable/OTC/NotoSansCJK-VF.otf.ttc" \
  "$NOTO_DIR/NotoSansCJK-VF.otf.ttc"
fetch \
  "${GH_PROXY}https://raw.githubusercontent.com/notofonts/noto-cjk/main/Serif/Variable/OTC/NotoSerifCJK-VF.otf.ttc" \
  "$NOTO_DIR/NotoSerifCJK-VF.otf.ttc"

# League Spartan, static weights. LilyPond cannot select named instances of a
# variable font, so use the upstream static builds instead.
for weight in Light Regular Medium SemiBold Bold; do
  fetch \
    "${GH_PROXY}https://raw.githubusercontent.com/googlefonts/league-spartan/master/fonts/ttf/LeagueSpartan-$weight.ttf" \
    "$LEAGUE_SPARTAN_DIR/LeagueSpartan-$weight.ttf"
done

# Unna, four weights plus italics (Fontsquirrel zip). It is fetched last so a
# blocked Fontsquirrel download does not prevent the other fonts from updating.
fetch_unna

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
