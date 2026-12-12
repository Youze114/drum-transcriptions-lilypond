# Drum Transcriptions (LilyPond)

Personal drum score transcriptions written in [LilyPond](https://lilypond.org/). 
**This repository contains source code only. No compiled PDFs are included.**

## Repository Structure

```text
.
├── assets/                     # Fonts and fontconfig settings
│   ├── fonts/                  # Local fonts directory (ignored by git)
│   ├── fonts.conf              # Local fontconfig configuration
│   └── ekmd-finale-maestro.scm # Esmuflily cache file for Finale Maestro
├── src/
│   ├── _include/               # Shared LilyPond helpers and styles
│   │   ├── presets.ily         # Page layout, fonts, global settings
│   │   ├── drum_legend.ily     # Variables for generating drum legends
│   │   └── generate.ily        # DrumStaff generation logic (\up / \down)
│   └── iron_maiden/            # Artist directories
│       └── powerslave          # Album directories
│           └── powerslave.ly   # Source file for the song
├── build/                      # Intermediate build artifacts (ignored by git)
├── dist/                       # Final released PDFs (ignored by git)
├── Makefile                    # Build pipeline
└── .gitignore
```

## Prerequisites

To compile the scores, you need:
- **LilyPond** (v2.26 or later recommended)
- **GNU Make**
- **If you use the default font settings**
  - `assets/fonts.conf`
  - `assets/ekmd-finale maestro.scm`
  - Finale Maestro
  - Noto Sans CJK SC
  - Noto Serif CJK SC
  - League Spartan
  - Unna
  - Courier Prime

Unna is vendored in `assets/fonts/unna/` with the Light, Regular, Medium, and
Bold weights plus italics; `scripts/install_fonts.sh` fetches the other fonts.

Install LilyPond on Linux (example for Arch Linux):
```bash
sudo pacman -S lilypond
```

Install `fonts.conf` on Linux (example for user directory):
```bash
cp assets/fonts.conf ~/.config/fontconfig/conf.d/99-lilypond.conf
```

Install Esmuflily:
See on [Esmuflily Official Manual](http://www.ekmelic-music.org/tools/esmuflily/esmuflily.pdf)

Install `assets/ekmd-finale maestro.scm` on Linux (example for system directory and LilyPond 2.26.0):
```bash
cp assets/ekmd-finale\ maestro.scm /usr/share/lilypond/2.26.0/ly/
```

## How to Build

Use the provided `Makefile`:

- **Compile all scores** (outputs to `build/`):
  ```bash
  make
  ```
  *(This uses `make -j$(nproc)` by default for parallel compilation)*

- **Compile a single score**:
  ```bash
  make build/iron_maiden/powerslave.pdf
  ```

- **Build and copy to `dist/`** (release mode):
  ```bash
  make dist
  ```

- **Clean up**:
  ```bash
  make clean
  ```

## How to Add a New Score

1. Create a new `.ly` file in `src/<artist>/<album>/<song>.ly`.
2. Define the upper and lower drum voices:
   ```lilypond
   \version "2.26.0"
   \include "../../_include/presets.ily"

   up = \drummode { ... }
   down = \drummode { ... }

   \include "../../_include/generate.ily"
   ```
3. Run `make` to compile.

## Copyright & Disclaimer

This repository is for **personal practice and educational purposes only**. 
All musical compositions and underlying copyrights belong to their respective owners (e.g., Iron Maiden). 
Please do not use these transcriptions for commercial purposes. 

If you are a copyright holder and wish to have a transcription removed, please contact me.
