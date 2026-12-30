# blutdoc

An independent document converter written in [Blood](https://blood-lang.org/). The implementation uses the [Pandoc user guide](https://pandoc.org/MANUAL.html) and the Pandoc executable as compatibility references. The converter itself runs without Pandoc or an external document engine.

## Build and run

Tested with Blood 0.0.23. Run `just` to list recipes.

```sh
just verify
just run -f markdown -t html -o page.html notes.md
just run -s -o combined.html intro.md chapter.md
just run -o notes.docx notes.md
just run -o notes.epub notes.md
just run --citeproc --bibliography references.bib paper.md
just pdf README.md output/pdf/README.pdf
```

The CLI reads stdin when no files are supplied and writes stdout when no output path is supplied. Use `-` to name either stream explicitly. File extensions select the format when recognized. Markdown is the default input and HTML is the default output. Use `--wrap=none` for unwrapped output.

## Formats

Run `just run --list-input-formats` or `just run --list-output-formats` for the current list. Readers and writers cover Markdown, CommonMark, GFM, CommonMark X, HTML, DOCX, EPUB, ODT, Jupyter notebooks, Pandoc JSON, LaTeX, Org, reStructuredText, BibTeX, BibLaTeX, and CSL JSON. CSV, TSV, and RIS have readers. PDF, Typst, man, and RTF have writers.

The Markdown parser handles nested lists and quotes, heading and code attributes, pipe tables and captions, figures, raw HTML, reference links, and footnotes in selected writers. HTML output supports numbered sections, a table of contents, local resource embedding, native MathML for common TeX expressions, and JSON and Bash syntax highlighting. Standalone HTML templates support variables, conditionals, and list loops.

The citation processor renders author-date citations or supported in-text CSL layouts in HTML, plain text, and PDF. It reads BibTeX, BibLaTeX, RIS, and CSL JSON bibliographies and supports citation warnings and JSON warning logs.

DOCX, EPUB, and ODT packages are read and written in Blood. Use `--extract-media=DIR` for DOCX, EPUB, and ODT to save embedded images and update their references. The native PDF writer paginates monospaced text with printable ASCII, Latin-1, and common Windows-1252 punctuation.

## Compatibility

Full Pandoc parity remains open. The [compatibility audit](parity-fixtures/COMPATIBILITY.md) tracks CLI and format coverage, fixture results, and remaining work. Each format supports a subset of the specification. Standalone templates, typography, and binary document layout can differ from Pandoc.

```sh
just parity
just parity-audit
```

These optional checks require an installed Pandoc. `just parity` compares unwrapped HTML for the README or a specified Markdown file. `just parity-audit` compares CLI listings, text and JSON fixtures, and document archive interoperability.
