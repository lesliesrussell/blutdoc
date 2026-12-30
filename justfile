set positional-arguments

# List available recipes
default:
    @just --list

# Type-check the Blood package
check:
    blood check

# Run the conversion tests (or pass Blood test flags)
test *args:
    blood test "$@"

# Build the blutdoc executable
build:
    blood build

# Convert a document (pass blutdoc flags and filenames)
run *args:
    @blood run -- "$@"

# Read the Blood language or standard-library guide
guide *topic:
    @blood guide "$@"

# Type-check, test, and build
verify: check test build

# Convert Markdown or plain text to PDF
pdf input output:
    @blood run -- -t pdf -o "$2" "$1"

# Compare HTML output with Pandoc on a Markdown file
parity input="README.md":
    #!/usr/bin/env sh
    set -eu
    scratch=$(mktemp -d)
    trap 'rm -f "$scratch/actual.html" "$scratch/expected.html"; rmdir "$scratch"' EXIT
    blood run -- -f markdown -t html --wrap=none -- "$1" > "$scratch/actual.html"
    pandoc -f markdown -t html --wrap=none --syntax-highlighting=none -- "$1" > "$scratch/expected.html"
    diff -u "$scratch/expected.html" "$scratch/actual.html"

# Audit CLI and conversion parity against an installed Pandoc
parity-audit oracle="pandoc": build
    @blood run blutdoc.parity.main -- ./blutdoc "$1"

# Regenerate the README HTML and native PDF previews
readme:
    @mkdir -p output/pdf
    @just run -s -o README.html README.md
    @just pdf README.md output/pdf/README.pdf
