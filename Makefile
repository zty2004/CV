.PHONY: all en cn diy clean clean-tmp

EN_PARTS := $(wildcard parts/en/*.tex parts/en/*/*.tex)
CN_PARTS := $(wildcard parts/cn/*.tex parts/cn/*/*.tex)
COMMON_PARTS := $(wildcard parts/common/*.tex)
PDFS := cv.pdf cv-cn.pdf cv-diy.pdf

all: $(PDFS)

en: cv.pdf
cn: cv-cn.pdf
diy: cv-diy.pdf

cv.pdf: $(EN_PARTS)
cv-cn.pdf: $(CN_PARTS)
cv-diy.pdf: $(EN_PARTS) $(CN_PARTS)

%.pdf: %.tex $(COMMON_PARTS)
	xelatex -interaction=nonstopmode -halt-on-error $<
	xelatex -interaction=nonstopmode -halt-on-error $<

clean-tmp:
	rm -f *.aux *.log *.out *.toc *.synctex.gz *.bbl *.blg *.fdb_latexmk *.fls *.bcf *.xml *.minted
	rm -rf _minted*

clean: clean-tmp
	rm -f $(PDFS)
