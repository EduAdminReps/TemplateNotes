# CLAUDE.md — Guidance for Drafting Notes and Guidelines

## Purpose

This folder is a reusable Pandoc-markdown scaffold for non-technical documents —
notes,
guidelines,
meeting minutes,
design docs,
policy drafts,
and similar prose.
The single source file [main.md](main.md) builds to both PDF and DOCX via `just build`,
so iteration is fast
and the same source can be shared with LaTeX-friendly and Word-friendly readers.

## First steps for a new document

1. **Edit the YAML frontmatter**
   at the top of [main.md](main.md):
   set the title,
   subtitle,
   author(s),
   and date.
   The frontmatter keys Pandoc understands for both PDF and DOCX include
   `title`,
   `subtitle`,
   `author`,
   `date`,
   `abstract`,
   `lang`,
   `toc`,
   and `numbersections`.
   PDF-only keys like `papersize`,
   `fontsize`,
   `geometry`,
   `linestretch`,
   `mainfont`,
   `linkcolor`,
   and `urlcolor` are ignored by the DOCX writer —
   keep them in the frontmatter regardless.
2. **Replace the sample sections** with your content.
   One `#` heading per top-level section;
   `##` for subsections.
   Pandoc autogenerates section numbers and the ToC
   from `numbersections: true` and `toc: true` in the frontmatter.
3. **Drop images** into [figures/](figures/) and reference them as
   `![Caption.](figures/name.png){width=60%}`.
   The justfile adds `figures/` and `resources/` to the Pandoc resource path,
   so relative paths work from any subdirectory.
4. **Build** with `just build` (both outputs),
   `just pdf`,
   or `just docx`.

## Folder structure

```
TemplateNotes/
├── CLAUDE.md               This file.
├── README.md               Quick usage reference.
├── main.md                 The document source (Pandoc markdown + YAML frontmatter).
├── justfile                Build / view / clean targets.
├── .gitignore              Build artifacts.
├── figures/                Images referenced from main.md.
├── resources/
│   └── SEMBR.md            Writing-style guide (semantic line breaks).
├── templates/
│   └── reference.docx      (optional) DOCX style reference — generate via 'just reference-docx'.
└── output/                 Built main.pdf and main.docx (git-ignored).
```

## Build pipeline

- **PDF:** `pandoc main.md --pdf-engine=xelatex -o output/main.pdf`.
  Pandoc translates markdown to LaTeX in memory,
  then `xelatex` produces the PDF.
  No intermediate `.tex` file is kept;
  if you need one for debugging,
  add `-t latex -o output/main.tex` temporarily.
- **DOCX:** `pandoc main.md -o output/main.docx`.
  If [templates/reference.docx](templates/reference.docx) exists,
  Pandoc uses its paragraph and character styles for the output.
  Run `just reference-docx` once to generate a starter you can restyle.
- **Math:** rendered natively in PDF,
  converted to Office Math (OMML) in DOCX —
  editable in Word's equation editor.
- **Resource resolution:** images and `resources/*` files are found via
  `--resource-path=.:figures:resources` (set in the justfile).

## Writing style

Follow **[resources/SEMBR.md](resources/SEMBR.md)** (semantic line breaks):
one clause per source line,
break at sentence and subordinate-clause boundaries,
no hard column wrap.
Rendered PDF and DOCX are unchanged;
`git diff`,
`git blame`,
and merges are dramatically better.
Use this style for every `.md` file you edit in this folder,
including this one.

## Multi-file documents

For longer documents,
split content into `sections/01-intro.md`,
`sections/02-body.md`,
etc.,
and change the `src` variable at the top of the [justfile](justfile) from
`main + ".md"` to a space-separated list (Pandoc concatenates inputs in order):

```just
src := "sections/01-intro.md sections/02-body.md sections/03-conclusion.md"
```

Put the YAML frontmatter in a standalone `metadata.yaml` and list it first,
or keep it atop the first section file.

## Build

```bash
just build            # PDF + DOCX into output/
just pdf              # PDF only
just docx             # DOCX only
just watch            # rebuild on save (requires fswatch)
just view             # open both outputs
just reference-docx   # generate templates/reference.docx for DOCX style tweaks
just clean            # remove output/
```
