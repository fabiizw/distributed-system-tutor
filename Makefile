MASTER=$(shell find excercises -type f -name '*.tex' | sed 's/\.tex//g') \
	$(shell find solutions -type f -name '*.tex' | sed 's/\.tex//g') \

ifeq ($(strip $(FILES)),)
FILES=$(MASTER)
endif

all: clean
	@for file in $(FILES); do \
		echo "Compiling $$file..."; \
		pdflatex $$file.tex; \
		test -f $$file.aux && ( bibtex $$file; pdflatex $$file.tex ) || echo "No Bibtex"; \
		pdflatex $$file.tex; \
	done

clean:
	@rm -rf *.aux *.bbl *.blg *.brf *.log *.lof *.lot *.lol *.out *.tcp *.toc *.tps *.bak *.backup *.pdfsync *.synctex.gz *.*~ *.run.xml *.fdb_latexmk
	@for i in aux bbl blg brf log lof lot lol out tcp toc tps bak backup pdfsync synctex.gz run.xml fdb_latexmk; do find . -name "*.$$i" -exec rm {} + ; done
	@find . -name "*.*~" -exec rm {} +

cleanall: clean
	@rm -f *.pdf *.dvi

test: clean
	@for file in $(FILES); do \
		echo "Testing $$file..."; \
		pdflatex -interaction=nonstopmode -halt-on-error $$file.tex; \
		test -f $$file-blx.bib && ( bibtex $$file; pdflatex $$file.tex ) || echo "No Bibtex"; \
		pdflatex $$file.tex; \
	done

press: all
	@for file in $(FILES); do \
		ps2pdf14 -dPDFSETTINGS=/prepress $$file.pdf; \
	done
