# Introduction

This is a template for notes,
guidelines,
meeting minutes,
and other non-technical prose
that you want to keep as Pandoc markdown
and render to either PDF or DOCX.

Replace the YAML frontmatter in [main.md](../main.md) with your own metadata,
then edit the section files under [sections/](.) —
the build order is controlled by [sections/INDEX.md](INDEX.md).
Build with `just pdf`,
`just docx`,
or `just build` (both).

# Writing style

Source files in this repo follow **semantic line breaks** —
one clause per line,
break at sentence boundaries,
no hard column wrap.
See [resources/SEMBR.md](../resources/SEMBR.md) for the full convention.
The rendered output is identical;
what changes is the quality of `git diff`,
`git blame`,
and merges.
