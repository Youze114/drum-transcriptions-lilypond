# Drum Transcriptions (LilyPond)

Personal drum score transcriptions written in [LilyPond](https://lilypond.org/). 
**This repository contains source code only. No compiled PDFs are included.**

## Repository Structure

```text
.
├── src/
│   ├── _include/           # Shared LilyPond helpers and styles
│   │   ├── presets.ily     # Page layout, fonts, global settings
│   │   ├── drum_legend.ily # Variables for generating drum legends
│   │   └── generate.ily    # DrumStaff generation logic (\up / \down)
│   └── iron_maiden/        # Artist directories
|       └── powerslave      # Album directories
│           └── powerslave.ly   # Source file for the song
├── build/                  # Intermediate build artifacts (ignored by git)
├── dist/                   # Final released PDFs (ignored by git)
├── Makefile                # Build pipeline
└── .gitignore
```

## Prerequisites

To compile the scores, you need:
- **LilyPond** (v2.26 or later recommended)
- **GNU Make**

Install LilyPond on Linux (example for Arch Linux):
```fish
sudo pacman -S lilypond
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
