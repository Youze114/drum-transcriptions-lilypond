SRC_DIR   := src
BUILD_DIR := build
DIST_DIR  := dist

LILYPOND  := lilypond
LPFLAGS   := -dno-point-and-click -I $(abspath $(SRC_DIR)/_include)
NPROC     := $(shell nproc 2>/dev/null || echo 1)

# Use the repository's fontconfig setup: assets/fonts plus the system fonts.
export FONTCONFIG_FILE := $(abspath assets/fontconfig/fonts.conf)

SOURCES := $(shell find $(SRC_DIR) -name '*.ly' | sort)
HEADERS := $(shell find $(SRC_DIR) -name '*.ily' | sort)

PDFS    := $(SOURCES:$(SRC_DIR)/%.ly=$(BUILD_DIR)/%.pdf)

.PHONY: all dist clean help

all: $(PDFS)

$(BUILD_DIR)/%.pdf: $(SRC_DIR)/%.ly $(HEADERS)
	@mkdir -p $(dir $@)
	$(LILYPOND) $(LPFLAGS) -o $(@:.pdf=) $<

dist: all
	@mkdir -p $(DIST_DIR)
	@for pdf in $(PDFS); do \
		rel=$${pdf#$(BUILD_DIR)/}; \
		mkdir -p "$(DIST_DIR)/$$(dirname $$rel)"; \
		cp "$$pdf" "$(DIST_DIR)/$$rel"; \
	done
	@echo "-> Release complete：$(DIST_DIR)/"

clean:
	rm -rf $(BUILD_DIR) $(DIST_DIR)

help:
	@echo "make            build all scores -> build/"
	@echo "make -jN        parallel build (N = CPU cores, e.g. make -j\$$(nproc))"
	@echo "make dist       build and copy PDFs to dist/"
	@echo "make clean      remove build/ and dist/"
	@echo "make build/<artist>/<album>/<song>.pdf  build a single score"
