# blutdoc handoff

## Goal and constraints

Build an independent Pandoc-compatible converter in Blood. Use the public manual, format standards, and Pandoc's observable CLI output as references. Keep conversion, rendering, and package I/O in Blood. Pandoc is an optional test oracle. The explicit JSON filter hook can run a user-supplied executable. Put recurring project commands in the root `justfile`.

## Last verified baseline

- Blood 0.0.23 and Pandoc 3.14 on arm64 macOS.
- `just verify` passed 116 tests and built the executable.
- `just parity-audit` reported 78 matches, zero required failures, and one tracked difference in the default standalone HTML template.
- The CLI inventory still lists 39 Pandoc-only option names, 33 input format names, and 54 output format names. These are counts of advertised names, including aliases. Shared names can have partial coverage.
- DOCX, EPUB, and ODT package interoperability passed the audit. ODT image extraction also preserved the original PNG byte for byte.

## Resume

```sh
just verify
just parity-audit
just parity
```

Run Blood check, test, and build commands sequentially in the shared checkout. Concurrent commands have superseded each other's compiler ownership. Use isolated copies for parallel agent checks. Run `just readme` to regenerate the HTML and PDF previews after README changes.

## Where to work

| Area | Entry points |
| --- | --- |
| CLI, defaults, and execution | `main.blood`, `options.blood`, `defaults.blood`, `filters.blood` |
| Shared document model and Markdown | `document.blood`, `inline.blood`, `writer.blood`, `dialect.blood`, `list.blood`, `table.blood` |
| HTML output and layout | `template.blood`, `sections.blood`, `wrapping.blood`, `highlight.blood`, `mathml.blood` |
| Citations and interchange | `citations.blood`, `csl_style.blood`, `bibliography.blood`, `pandoc_json.blood`, `pandoc_json_reader.blood` |
| Binary documents | `zip.blood`, `archive_media.blood`, format-specific DOCX, EPUB, and ODT files, and `pdf.blood` |
| Notebook input and output | `notebook.blood` |
| Oracle and regression coverage | `parity_audit.blood`, `parity-fixtures/`, and `*_test.blood` |

The model stores block structure and represents many inlines as Markdown text. Several writers scan that text independently. Changes to inline syntax can affect output differently across writers and the JSON filter bridge, so exercise affected writers through the CLI as well as unit tests.

## Remaining work

1. Improve standalone HTML parity. Start with the known-gap fixture and compare document structure, metadata, and CSS independently.
2. Expand representative Markdown and Pandoc JSON cases, especially rich tables, complex inline nodes, citations, and metadata. A richer shared inline model would reduce duplicate parsing as coverage grows.
3. Expand CLI and format coverage using the inventory in `just parity-audit`. Major areas include Lua filters, full CSL and locale handling, syntax highlighting languages and themes, advanced archive styles, and native PDF fonts, Unicode shaping, and layout.
4. Add a fixture for each compatibility change and make it required after it matches. Keep the compatibility matrix current. Use semantic reopen or extraction checks for binary outputs whose package bytes can differ.

See [README.md](README.md) for usage and [COMPATIBILITY.md](parity-fixtures/COMPATIBILITY.md) for the current coverage matrix.
