# Drum Transcriptions (LilyPond)

Personal drum-set transcriptions written in [LilyPond](https://lilypond.org/).
The repository contains **source files only**; compiled PDFs and other build
artifacts are ignored.

## Repository layout

```text
.
├── assets/
│   ├── fontconfig/fonts.conf   # fontconfig setup used by make
│   └── fonts/                  # local fonts (ignored except vendored Unna)
├── scripts/
│   └── install_fonts.sh        # downloads the non-vendored fonts
├── src/
│   ├── _include/
│   │   ├── presets.ily         # entry point: includes all modules in bits/
│   │   ├── bits/               # setup, helpers, counters, paper, layout
│   │   └── drum_styles/
│   │       ├── mike_portnoy.ily   # Portnoy-style mapping and legend
│   │       └── nicko_mcbrain.ily  # McBrain-style mapping and legend
│   └── iron_maiden/
│       └── powerslave/
│           └── 07_powerslave.ly  # complete score example
├── build/                      # generated PDFs (ignored)
├── dist/                       # release copies (ignored)
├── makefile
└── README.md
```

Scores live at `src/<artist>/<album>/<track>_<song>.ly`. The build output keeps
the same directory structure under `build/`.

## Requirements

- **LilyPond 2.26.0** or later
- **GNU Make**
- **Esmuflily** (`esmufl.ily` and the `ekmd*.scm` files in LilyPond's search
  path). It is not vendored in this repository.
- **Sebastiano** music font. It is not bundled with LilyPond; install it into
  LilyPond's `fonts/otf/` directory (see below).
- **text fonts** used by the preset (see below)
- `bash` and either `curl` or `wget` for `scripts/install_fonts.sh`
- `unzip`, `bsdtar`, or `python3` for extracting the Unna archive

Install LilyPond, for example on Arch Linux:

```bash
sudo pacman -S lilypond
```

### Esmuflily

`src/_include/presets.ily` uses:

```lilypond
ekmFont = "Bravura"
\include "esmufl.ily"
```

Install Esmuflily following its official manual so that `esmufl.ily` and the
`ekmd*.scm` files are available to LilyPond, for example in
`/usr/share/lilypond/2.26.0/ly/`. If LilyPond reports that `esmufl.ily` cannot
be found, this step is missing.

### Sebastiano

The preset uses the
[Sebastiano](https://github.com/OpenLilyPondFonts/sebastiano) music font, which
is **not** shipped with LilyPond. Download or clone that repository and copy
its `otf/*.otf` files into LilyPond's music-font directory, for example
`/usr/share/lilypond/2.26.0/fonts/otf/`:

```bash
git clone https://github.com/OpenLilyPondFonts/sebastiano
sudo cp sebastiano/otf/*.otf /usr/share/lilypond/2.26.0/fonts/otf/
```

Adjust the version in the destination path to match your LilyPond installation.
If `fonts.music = "sebastiano"` cannot be resolved, LilyPond falls back to its
default music font and the noteheads will look different.

## Fonts

The preset uses these font families:

| Role | Font | Source |
| --- | --- | --- |
| Music notation | Sebastiano | [OpenLilyPondFonts/sebastiano](https://github.com/OpenLilyPondFonts/sebastiano), install manually |
| EKM/SMuFL glyphs | Bravura, BravuraText | `install_fonts.sh` |
| Serif text | Unna (Light, Regular, Medium, Bold + italics) | vendored in `assets/fonts/unna/` |
| Sans text | League Spartan | `install_fonts.sh` |
| CJK sans | Noto Sans CJK SC | `install_fonts.sh` |
| CJK serif | Noto Serif CJK SC | `install_fonts.sh` |
| Monospace | Courier Prime | `install_fonts.sh` |

`presets.ily` selects Sebastiano for notes, so install it as described above;
LilyPond does not ship it. Bravura is used through Esmuflily for the EKM glyphs
in the drum legend. Unna is vendored because Fontsquirrel blocks scripted
downloads. The other fonts are downloaded into `assets/fonts/`; those binaries
are ignored by git, so only the vendored Unna files are tracked.

```bash
./scripts/install_fonts.sh
```

Useful options and environment variables:

```bash
./scripts/install_fonts.sh --dry-run          # show what would be fetched
./scripts/install_fonts.sh --force            # re-download everything
GH_PROXY= ./scripts/install_fonts.sh          # bypass the GitHub mirror
UNNA_URL=file:///path/to/unna.zip ./scripts/install_fonts.sh
```

`GH_PROXY` defaults to `https://ghproxy.net/` for GitHub downloads. The Unna
archive comes from Fontsquirrel by default, but `UNNA_URL` can point at a local
copy.

`assets/fontconfig/fonts.conf` adds `assets/fonts` to fontconfig and maps the
LilyPond families:

- `ly text` → Unna, with Noto Serif CJK SC as fallback
- `ly display` → League Spartan, with Noto Sans CJK SC as fallback
- `ly code` → Courier Prime

The custom family names deliberately avoid the words `serif`, `sans`, and
`mono`. Fontconfig's `48-guessfamily` appends a generic family to names
containing those words, after which a user-level alias such as generic
`serif` → Unna Light can override weight matching and make bold text resolve to
a Light face. Neutral names keep `font-series = #'bold` working as expected.

The makefile exports `FONTCONFIG_FILE` automatically, so `make` uses the
repository fonts without any extra setup. When invoking LilyPond directly, set
it yourself:

```bash
FONTCONFIG_FILE="$PWD/assets/fontconfig/fonts.conf" \
  lilypond -I "$PWD/src/_include" -dno-point-and-click score.ly
```

Do not copy `assets/fontconfig/fonts.conf` to `~/.config/fontconfig/` as-is:
its `assets/fonts` path is resolved relative to the file, so the copy would
look in the wrong directory.

## Building

```bash
make                                      # build every score into build/
make -j"$(nproc)"                         # parallel build
make build/iron_maiden/powerslave/07_powerslave.pdf
make dist                                 # build and copy PDFs into dist/
make clean                                # remove build/ and dist/
make help
```

`make` is sequential by default. For a single score, use the full nested
target path; `build/iron_maiden/powerslave.pdf` is not a target.

## Adding a score

1. Create `src/<artist>/<album>/<track>_<song>.ly`.
2. Set the drum style **before** including the preset, then define the two
   voices and the score:

   ```lilypond
   \version "2.26.0"

   #(define drumStyle "mike_portnoy")
   \include "presets.ily"

   \header {
     title = "..."
     composer = "..."
   }

   up = \drummode {
     \time 4/4
     % upper voice: cymbals, snare, toms
   }

   down = \drummode {
     % lower voice: bass drum, hi-hat pedal
   }

   \drumLegend

   \score {
     \new DrumStaff \with {
       instrumentName = "Drums"
     } \drummode {
       <<
         { \new DrumVoice { \voiceOne \up } }
         { \new DrumVoice { \voiceTwo \down } }
       >>
     }
   }
   ```

   `\include "presets.ily"` works because the makefile passes
   `-I src/_include`. For a manual LilyPond invocation, add the same `-I`
   option.

   The available styles are `mike_portnoy` and `nicko_mcbrain`. The Powerslave
   transcription uses `nicko_mcbrain`; `mike_portnoy` is the fallback when
   `drumStyle` is not set.

3. Build it with the full target path:

   ```bash
   make build/<artist>/<album>/<track>_<song>.pdf
   ```

See `src/iron_maiden/powerslave/07_powerslave.ly` for a complete example with
section labels and notation helpers.

### Section labels

`presets.ily` wraps section labels in `\mybox` automatically. Its `\section`
command emits LilyPond's section division and a boxed label in one step:

```lilypond
\section "Chorus"
```

Use `\boxedSectionLabel "Chorus"` for a boxed label without a section
division, and `\sectionBreak` for the original unlabelled section division.
LilyPond's built-in `\sectionLabel` remains available for unboxed labels.

### Notation helpers

`presets.ily` provides several shorthand commands:

- `\accel` / `\stopAccel`, `\rall` / `\stopRall` — dashed tempo-change spanners
- `\freeSlash` / `\rhythmicSlash` / `\stopSlash` — stemless or rhythmic slash
  notation for improvised passages. Write `rhythm` as the placeholder (printed
  as a slash on the middle line) and `kick` for bass drums (kept as cue-size
  normal noteheads on the first space above the staff, position 5). These
  names are independent of the selected drum style and do not replace its
  `drumPitchNames` aliases. Stem and beam hiding applies only to the voice that
  calls `\freeSlash`; the slash style and cue-size bass drum apply staff-wide.
  During `\freeSlash` and `\rhythmicSlash`, staff-level rest- and stem-direction
  overrides put second-voice rests above the staff and point stems upward;
  `\stopSlash` removes them and returns to the normal downward defaults.
- `\startMeasureCount` / `\stopMeasureCount` — LilyPond's measure counter. The
  staff is configured to print only 4, 8, 12, … in serif with parentheses,
  centered below the measure/staff, so long improvised passages are easier to
  count. Trigger it manually around the passage you want to count.
- Percent-repeat counters are placed below the staff and use the same serif
  italic style and parentheses as `\startMeasureCount`: single-bar repeats
  print `(4)`, `(8)`, … (every fourth repeat count) and two-bar repeats print
  `(2)`, `(4)`, … (every second repeat count).
- `\fill` / `\solo` / `\stopFill` / `\stopSolo` — dashed Fill/Solo brackets with
  a downward hook at the end
- `\section "..."` — section division plus a `\mybox`-framed label;
  `\boxedSectionLabel "..."` adds only the boxed label, and `\sectionBreak`
  keeps the plain section division available
- `\mybox { ... }` — boxed-label markup helper (use it as
  `\markup \mybox { ... }`)
- `\gr` — acciaccatura; `\pr` — parenthesized note
- `\buzz { ... }` — buzz-roll (closed-roll) stem symbol from Bravura; for
  LilyPond's conventional three-slash roll notation use tremolo, e.g.
  `sn4:32` or `sn8:32~ 8:32`
- `\voiceOne` / `\voiceTwo` — voice settings with slur directions adjusted for
  the two-voice drum staff

The fill/solo and tempo spanners attach the start to the note they follow:

```lilypond
cr4\accel 4 4 4 \stopAccel |
cr4\rall 4 4 r4\stopRall |

\freeSlash rhythm4 kick4\fill rhythm kick \stopFill \stopSlash |

\freeSlash \startMeasureCount
\repeat unfold 12 { rhythm4 rhythm rhythm rhythm | }
\stopMeasureCount \stopSlash |

\rhythmicSlash rhythm8 kick\solo rhythm kick rhythm kick rhythm kick \stopSolo \stopSlash |
```

### Adding a drum style

Create `src/_include/drum_styles/<name>.ily`, using `mike_portnoy.ily` or
`nicko_mcbrain.ily` as the reference. It must define `my-drum-style-table`,
`my-drum-pitch-names`, `drumLegendMusic`, and `drumLegend`, and call
`#(set! drumPitchNames my-drum-pitch-names)`. Then select it in the score:

```lilypond
#(define drumStyle "<name>")
\include "presets.ily"
```

If `drumStyle` is not set, `presets.ily` falls back to `"mike_portnoy"`.

## Troubleshooting

- **`esmufl.ily` not found** — install Esmuflily into LilyPond's `ly` search
  path; see above.
- **Notes use the wrong music font** — Sebastiano is not bundled with LilyPond.
  Copy its `otf/*.otf` files into `fonts/otf/` as described above.
- **Missing glyphs or wrong text font** — run `./scripts/install_fonts.sh` and
  verify that `FONTCONFIG_FILE` points at `assets/fontconfig/fonts.conf`.
  `fc-match Unna` should report the vendored font.
- **Unna download blocked by Fontsquirrel** — the eight OTFs and `OFL.txt` are
  already vendored. To refresh them, download the archive manually and use
  `UNNA_URL=file:///path/to/unna.zip`.
- **GitHub downloads fail** — keep or change `GH_PROXY`, or set `GH_PROXY=`
  to download directly.
- **A single-score build target does not exist** — include the full path below
  `src/`, for example `build/iron_maiden/powerslave/07_powerslave.pdf`.
- **No PDFs after cloning** — PDFs are generated into `build/` and `dist/`,
  both of which are ignored by git.

## Copyright and disclaimer

This repository is for **personal practice and educational purposes only**.
All musical compositions and underlying copyrights belong to their respective
owners (for example, Iron Maiden). Do not use these transcriptions for
commercial purposes.

If you are a copyright holder and would like a transcription removed, please
open an issue or contact the repository owner.
