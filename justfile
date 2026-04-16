main       := "main"
metadata   := main + ".md"
index      := "sections/INDEX.md"
outdir     := "output"
pdf_engine := "xelatex"

# Parse sections/INDEX.md: every bulleted '*.md' filename becomes a source,
# in the order it appears.  Lines that are not such bullets are ignored.
sections := `sed -n 's|^- *\([A-Za-z0-9_.-]*\.md\).*|sections/\1|p' sections/INDEX.md | tr '\n' ' '`
src      := metadata + " " + sections

# Pandoc flags common to every output format
pandoc_common := "--from=markdown+yaml_metadata_block+pipe_tables+footnotes+task_lists+definition_lists+tex_math_dollars+raw_tex" + \
                 " --standalone" + \
                 " --resource-path=.:figures:resources"

default: build

# Build both PDF and DOCX
build: pdf docx

# Render to PDF via pandoc → LaTeX → pdf_engine
pdf:
    mkdir -p {{outdir}}
    pandoc {{pandoc_common}} \
        --pdf-engine={{pdf_engine}} \
        --number-sections \
        --toc \
        -o {{outdir}}/{{main}}.pdf {{src}}

# Render to DOCX. If templates/reference.docx exists, use it for styles.
docx:
    mkdir -p {{outdir}}
    pandoc {{pandoc_common}} \
        --number-sections \
        --toc \
        $(test -f templates/reference.docx && echo "--reference-doc=templates/reference.docx") \
        -o {{outdir}}/{{main}}.docx {{src}}

# Print the resolved build source list (metadata + sections/INDEX.md entries)
sources:
    @echo {{src}}

# Generate a starter reference.docx you can restyle in Word / LibreOffice
reference-docx:
    mkdir -p templates
    pandoc -o templates/reference.docx --print-default-data-file reference.docx
    @echo "Edit templates/reference.docx to customize DOCX styles, then rerun 'just docx'."

# Continuous rebuild on save (requires fswatch)
watch:
    @command -v fswatch >/dev/null 2>&1 || { echo "fswatch not found — install via 'brew install fswatch'"; exit 1; }
    fswatch -o {{metadata}} {{index}} sections/ figures/ resources/ 2>/dev/null | xargs -n1 -I{} just build

view: build
    open {{outdir}}/{{main}}.pdf
    open {{outdir}}/{{main}}.docx

view-pdf: pdf
    open {{outdir}}/{{main}}.pdf

view-docx: docx
    open {{outdir}}/{{main}}.docx

clean:
    rm -rf {{outdir}}
