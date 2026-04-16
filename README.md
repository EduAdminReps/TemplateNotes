# Notes Template

A reusable Pandoc-markdown scaffold for notes,
guidelines,
meeting minutes,
design docs,
and other non-technical prose.
Copy this folder to start a new document;
edit the YAML frontmatter in [main.md](main.md)
and the section files under [sections/](sections/);
build with `just`.

## Layout

| Path                                       | Purpose                                                                 |
| ------------------------------------------ | ----------------------------------------------------------------------- |
| [main.md](main.md)                         | Document metadata (YAML frontmatter only).                              |
| [sections/](sections/)                     | One `.md` file per section, named descriptively.                        |
| [sections/INDEX.md](sections/INDEX.md)     | Ordered list of section files to include in the build.                  |
| [justfile](justfile)                       | `just pdf`, `just docx`, `just build`, `just watch`, `just view`.       |
| [figures/](figures/)                       | Images referenced from section files (created on first use).            |
| [resources/](resources/)                   | Cross-document reference material (style guide, checklists).            |
| [templates/](templates/)                   | Optional Pandoc templates and `reference.docx` for DOCX styling.        |
| `output/`                                  | Built `main.pdf` and `main.docx` (git-ignored).                         |

## Requirements

- [`pandoc`](https://pandoc.org) — 3.0 or newer recommended.
- [`just`](https://github.com/casey/just) — command runner.
- A LaTeX engine for PDF: `xelatex` (default), `pdflatex`, or `lualatex`.
  On macOS: `brew install --cask mactex-no-gui` or `brew install basictex`.
- Optional: [`fswatch`](https://github.com/emcrisostomo/fswatch) for `just watch`.

## Usage

```bash
just build         # render both output/main.pdf and output/main.docx
just pdf           # PDF only
just docx          # DOCX only
just watch         # rebuild on save (requires fswatch)
just view          # open both outputs
just view-pdf      # open only the PDF
just view-docx     # open only the DOCX
just clean         # remove output/
```

### Customizing DOCX styles

To restyle the DOCX output (fonts, heading colors, spacing, etc.):

```bash
just reference-docx                # writes templates/reference.docx
open templates/reference.docx      # edit styles in Word / LibreOffice
just docx                          # rebuild using your customized styles
```

### Switching the PDF engine

The justfile defaults to `xelatex` (good Unicode and font support).
To use a different engine,
edit `pdf_engine` at the top of [justfile](justfile) —
e.g., set it to `lualatex`,
`pdflatex`,
or `tectonic`.

## Style

Source lines follow semantic line breaks —
one clause per line.
See [resources/SEMBR.md](resources/SEMBR.md) for the convention and why it matters.
