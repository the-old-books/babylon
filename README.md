# Babylon

Run `make` to open the lead book or `make help` to list titles. Run `make check`
to validate the verse data. `make rebuild-BOOK` typesets the editable sources
into `build/`, and `make build` stages the checked-in PDFs in `editions/`.
Gilgamesh and Enuma Elish open with the series cover and a plate on cuneiform. [Script-history sources](SCRIPT-HISTORY.md)

For local release files, run `make gilgamesh-publish` or
`make enuma-elish-publish`. Each uses the editable sources and writes an
outlined print PDF and a checked EPUB to `runtime/`. Set `PUBLISH_EBOOK=0`
for the PDF alone, or run `make gilgamesh-ebook` or `make enuma-elish-ebook`
for the corresponding EPUB alone. Print outlining needs Ghostscript, qpdf and
Poppler. Gilgamesh EPUB generation needs Pandoc and EPUBCheck. Enuma Elish
uses the Logos workflow with EPUBCheck and Python packages pypdf and fontTools.

The reading layout gives each passage its own reference and leaves the third TeX
argument available for future commentary. Source and edition notes live alongside
the editable texts. [Provenance](PROVENANCE.md)
