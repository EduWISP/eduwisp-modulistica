# Genera ODT, DOCX e PDF da ogni modulo in Markdown (pandoc e LibreOffice).
SRC := $(wildcard moduli/*/*.md)
OUT := $(patsubst moduli/%.md,build/%.odt,$(SRC)) $(patsubst moduli/%.md,build/%.docx,$(SRC)) $(patsubst moduli/%.md,build/%.pdf,$(SRC))

all: $(OUT)

build/%.odt: moduli/%.md
	@mkdir -p $(dir $@)
	pandoc $< -o $@

build/%.docx: moduli/%.md
	@mkdir -p $(dir $@)
	pandoc $< -o $@

build/%.pdf: build/%.odt
	soffice -env:UserInstallation=file://$(CURDIR)/build/.lo --headless --convert-to pdf --outdir $(dir $@) $< >/dev/null

clean:
	rm -rf build

.PHONY: all clean
