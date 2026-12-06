.DEFAULT_GOAL := open

BOOKS := gilgamesh enuma-elish
PREFIX ?= $(HOME)/.global
ROOT_OPEN ?= xdg-open
PYTHON ?= python3
DEST := $(DESTDIR)$(PREFIX)/share/doc/old-books/babylon
PDFS := $(addprefix build/,$(addsuffix .pdf,$(BOOKS)))
REBUILDS := $(addprefix rebuild-,$(BOOKS))

.PHONY: help open open-pdf pdf build rebuild install develop uninstall clean check $(BOOKS) $(REBUILDS)
help:
	@printf '%s\n' 'Books: $(BOOKS)' \
	    'make BOOK opens its PDF; make rebuild-BOOK typesets the editable sources.' \
	    'make build | check | install | develop | uninstall | clean'

open open-pdf: gilgamesh
pdf: build/gilgamesh.pdf

$(BOOKS): %: build/%.pdf
	"$(ROOT_OPEN)" "$<"

build: $(PDFS)

build/%.pdf: editions/%.pdf
	install -D -m 644 "$<" "$@"

rebuild: $(REBUILDS)

rebuild-gilgamesh:
	$(MAKE) -C source/gilgamesh/gilgamesh build-pdf
	install -D -m 644 source/gilgamesh/gilgamesh/build/master.pdf build/gilgamesh.pdf

rebuild-enuma-elish:
	@$(PYTHON) -c 'import pypdf' 2>/dev/null || { echo 'Install pypdf for the Python used by make rebuild-enuma-elish.' >&2; exit 1; }
	cd source/enuma-elish && $(PYTHON) bin/logos.py pdf babylon-enuma-elish
	install -D -m 644 source/enuma-elish/babylon-enuma-elish/master.pdf build/enuma-elish.pdf

check:
	$(MAKE) -C source/gilgamesh/gilgamesh check
	cd source/enuma-elish && $(PYTHON) -B bin/logos.py validate babylon-enuma-elish

install: build
	install -d "$(DEST)"
	for pdf in $(PDFS); do install -T -m 644 "$$pdf" "$(DEST)/$$(basename "$$pdf")" || exit; done

develop: build
	install -d "$(DEST)"
	for pdf in $(PDFS); do ln -sfnT "$(CURDIR)/$$pdf" "$(DEST)/$$(basename "$$pdf")" || exit; done

uninstall:
	for book in $(BOOKS); do rm -f -- "$(DEST)/$$book.pdf" || exit; done

clean:
	rm -f -- $(PDFS)
	$(MAKE) -C source/gilgamesh/gilgamesh clean
	cd source/enuma-elish && $(PYTHON) bin/logos.py clean babylon-enuma-elish
