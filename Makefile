ROOT_DIR = .
FONT_DIR = fonts
BUILD_DIR = build
TEMPLATE_MAIN = template/main.typ
RENDER_PPI = 144

PACKAGE_NAME := $(shell sed -n 's/^name = "\(.*\)"/\1/p' typst.toml)
PACKAGE_VERSION := $(shell sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
PACKAGE_ROOT = $(BUILD_DIR)/typst-packages
LOCAL_PACKAGE_DIR = $(PACKAGE_ROOT)/preview/$(PACKAGE_NAME)/$(PACKAGE_VERSION)
LOCAL_PDF = $(BUILD_DIR)/main.pdf
BASELINE_DIR = $(BUILD_DIR)/visual-baseline
BASELINE_PAGES_DIR = $(BASELINE_DIR)/pages
CURRENT_DIR = $(BUILD_DIR)/visual-current
CURRENT_PAGES_DIR = $(CURRENT_DIR)/pages

all: compile

.PHONY: all compile compile-preview watch prepare-local-package compile-local format-check check render-baseline render-current visual-check

compile: compile-local

compile-preview:
	typst compile --root $(ROOT_DIR) --font-path $(FONT_DIR) $(TEMPLATE_MAIN)

watch: prepare-local-package
	mkdir -p $(BUILD_DIR)
	typst watch --root $(ROOT_DIR) --font-path $(FONT_DIR) --package-path $(PACKAGE_ROOT) $(TEMPLATE_MAIN) $(LOCAL_PDF)

prepare-local-package:
	rm -rf $(LOCAL_PACKAGE_DIR)
	mkdir -p $(LOCAL_PACKAGE_DIR)
	cp -a assets layouts pages utils lib.typ typst.toml thumbnail.png LICENSE README.md $(LOCAL_PACKAGE_DIR)/

compile-local: prepare-local-package
	mkdir -p $(BUILD_DIR)
	typst compile --root $(ROOT_DIR) --font-path $(FONT_DIR) --package-path $(PACKAGE_ROOT) $(TEMPLATE_MAIN) $(LOCAL_PDF)

format-check:
	typstyle --check .

check: format-check compile-local

render-baseline: compile-local
	rm -rf $(BASELINE_DIR)
	mkdir -p $(BASELINE_PAGES_DIR)
	cp $(LOCAL_PDF) $(BASELINE_DIR)/main.pdf
	pdftoppm -png -r $(RENDER_PPI) $(BASELINE_DIR)/main.pdf $(BASELINE_PAGES_DIR)/page

render-current: compile-local
	rm -rf $(CURRENT_DIR)
	mkdir -p $(CURRENT_PAGES_DIR)
	cp $(LOCAL_PDF) $(CURRENT_DIR)/main.pdf
	pdftoppm -png -r $(RENDER_PPI) $(CURRENT_DIR)/main.pdf $(CURRENT_PAGES_DIR)/page

visual-check: render-current
	tools/compare-rendered-pages.sh $(BASELINE_PAGES_DIR) $(CURRENT_PAGES_DIR)
