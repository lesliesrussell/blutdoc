# Pandoc compatibility audit

Run `just parity-audit` from the repository root. An optional argument selects a different Pandoc executable. The Blood audit compares advertised options and formats. Text fixtures compare byte for byte. JSON fixtures compare structurally. Fixture arguments disable wrapping and highlighting by default. Archive checks exercise DOCX, EPUB, and ODT using Pandoc as an independent reader and writer.

The audit exits with status 1 if a required comparison differs and 2 if it cannot complete. An output marked GAP is an acknowledged difference. When a gap closes, mark the fixture required in `parity_audit.blood`. Advertised names include aliases and partial implementations. Fixture results establish only the behavior they exercise.

| Area | Exercised behavior | Remaining coverage |
| --- | --- | --- |
| CLI and document setup | Format inference, stdin and stdout, file-scoped anchors, defaults files, wrapping, line endings, metadata files, templates, and warning logs | Remaining options, complete defaults and YAML syntax, platform differences, exit diagnostics, and warnings |
| Markdown and dialects | Headings, nested lists and quotes, figures, tasks, autolinks, tables and captions, attributes, raw HTML, reference links, and footnotes | Full CommonMark and Markdown extension conformance, advanced constructs, and dialect-specific formatting |
| HTML | HTML input and fragment output, metadata, basic standalone templates, section numbering and TOC, local assets, JSON and Bash highlighting, and native MathML | Exact default template, wider DOM and attribute fidelity, more highlighting languages and themes, slides, and remote resources |
| Text and source formats | LaTeX, Org, reStructuredText, Typst, man, RTF, and CSV/TSV input | Additional formats, TeX macros, richer reader syntax, and complete standalone style parity |
| JSON and notebooks | Pandoc 1.23 AST interchange and notebook cells, metadata, and common output MIME types | Full AST and notebook attachment fidelity, unsupported node types, and format-specific metadata |
| DOCX, EPUB, and ODT | Native package I/O, independent reopening, common document structure, images, EPUB chapters, and typed media extraction | Advanced package and style fidelity, Word reference templates and tracking, and additional archive formats |
| PDF | Native Blood pagination, common WinAnsi characters, tables rendered as text, and endnotes | Font embedding, full Unicode, shaping, images, and layout parity |
| Citations and processing | BibTeX, BibLaTeX, CSL JSON, and RIS; author-date citations, a subset of in-text CSL, and the executable JSON filter protocol | Full CSL and locale behavior, note styles, complete citation AST, Lua filters, and advanced templates |
