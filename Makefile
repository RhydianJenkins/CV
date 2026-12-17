IMAGE := texlive/texlive:latest
DOCKER_RUN := docker run --rm -v "$(CURDIR)":/work -w /work $(IMAGE)

.PHONY: build preview pages clean

build: ## Compile cv.tex to cv.pdf using the same TeX Live image as CI
	$(DOCKER_RUN) pdflatex -interaction=nonstopmode cv.tex

preview: build ## Render each page of cv.pdf to preview-N.png
	$(DOCKER_RUN) gs -sDEVICE=png16m -r150 -o preview-%d.png cv.pdf

pages: build ## Print the page count reported by pdflatex
	@grep -o 'Output written on cv.pdf (.*pages.*)' cv.log

clean: ## Remove build artefacts
	rm -f cv.aux cv.log cv.out cv.synctex.gz preview-*.png
