MAIN ?= beamersapienza
OUTDIR ?= output/pdf
PREVIEW_DIR ?= output/preview
ZIP_OUT ?= output/overleaf_upload.zip
DPI ?= 150

.PHONY: pdf preview zip clean

pdf:
	@mkdir -p $(OUTDIR)
	tectonic -o $(OUTDIR) $(MAIN).tex

preview: pdf
	@mkdir -p $(PREVIEW_DIR)
	@rm -f $(PREVIEW_DIR)/page-*.png
	pdftoppm -png -r $(DPI) $(OUTDIR)/$(MAIN).pdf $(PREVIEW_DIR)/page
	@echo "Rendered PNGs in $(PREVIEW_DIR)/"

zip:
	@mkdir -p $(dir $(ZIP_OUT))
	git archive --format=zip -o $(ZIP_OUT) HEAD
	@echo "Created clean Overleaf package: $(ZIP_OUT)"

clean:
	rm -rf $(PREVIEW_DIR) $(ZIP_OUT)
