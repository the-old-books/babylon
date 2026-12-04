<!-- logos:status:start -->
# Enuma Elish

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [Communio-Templorum/cuneiform-text-corpus](https://github.com/Communio-Templorum/cuneiform-text-corpus) in `src/cuneiform-text-corpus`. Commit `9a4bfa6ba0776d0c9b22e367244256e281d2ddc7`.
- 🟢 Structure: 7 tablets; original eBL line labels, including insertions and damaged text.
- 🟢 Text: 394 editorial passages, 394 paired passages, 7 chapters/sections.
- 🟢 Import: All 7 tablets, using eBL reconstructions and attached English. Original eBL labels (including primes, insertions and lacunae) are displayed; numeric file ordinals do not replace them. Cuneiform, where available, is a normalized rendering of the most legible attached manuscript, identified per passage; it is not the composite reconstruction.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 24.4 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- 🟢 Cuneiform: 394 manuscript-backed sign renderings; normalized Akkadian and source damage marks remain alongside them.
- ⚪ 2 source lines have no English in eBL; they carry an explicit gap notice. No translation was invented.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [Benjamin R. Foster (eBL edition)](https://www.ebl.lmu.de/corpus/L/1/2).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->
