# Semantic Line Breaks (SEMBR) for Pandoc Markdown Sources

**One clause per line.** Break source lines at the boundaries of meaning, not
at a fixed column. Rendered output is unchanged (Pandoc reflows paragraphs);
what changes is the *diff*.

## Why

- **Reviewable diffs.** Editing one sentence touches one line, so `git diff`
  and PR review highlight the actual change.
- **Stable blame.** `git blame` points to the author of a *sentence*, not a
  wrapped fragment.
- **Better merges.** Co-authors editing different sentences in the same
  paragraph do not conflict.
- **Lower cognitive load when rewriting.** Each line is a self-contained
  unit you can move, delete, or rephrase.

## Rules

1. **Break after every sentence.** Period, question mark, exclamation mark
   that ends a sentence — **not** every period.
   Do **not** break after a period that is part of:
   - an initial in a personal name (`Eric J. Smith`, `C. E. Shannon`),
   - an honorific or title (`Dr. Smith`, `Prof. Chen`, `Mr.`, `Mrs.`, `Ms.`),
   - a Latin abbreviation (`e.g.`, `i.e.`, `etc.`, `cf.`, `vs.`),
   - a unit, ordinal, or versioned name (`Fig. 3`, `Sec. 2`, `vol. 4`, `No. 7`, `U.S.`, `Ph.D.`),
   - a decimal number (`0.5`), a URL, a filename, a citation key.

   Rule of thumb: break only when the next character (after whitespace)
   begins a new sentence — typically a capital letter starting a new
   independent clause.
2. **Break before a long subordinate clause** introduced by *because,
   although, while, if, when, since, which, that*. Leave short subordinate
   clauses inline — a 4–6 word tail reads better on the same line than
   dangling on its own.
3. **Break around long parentheticals** and nonrestrictive relative clauses.
   Short asides (a handful of words) stay inline.
4. **Break a list only when items are long.** `A, B, and C` with short items
   stays on one line. Break to one-item-per-line when items are phrases or
   clauses.
5. **Do not hard-wrap at a column width.** No 80-column fill.
6. **Do not leave blank lines inside a paragraph.** Blank lines are
   paragraph breaks in markdown.
7. **Respect markdown block syntax.** Do not break inside a fenced code
   block, an inline code span, a link target, or a table row — the parser
   would see a different structure. Tables and code are line-oriented;
   paragraphs are where SEMBR applies.

**Overall aim:** the source should still read naturally for a human. If a
line-break would split a short, tight phrase and hurt readability, don't
insert it — SEMBR is about meaningful units, not maximal fragmentation.

## Example

### Not SEMBR (column-wrapped at ~80 chars):

```
A good meeting note opens with the decision, names the owner of every follow-up
action with a due date, and closes with the open questions that need another
meeting or an async answer — a wall of prose without these three anchors is a
leading cause of the same topic being re-litigated the following week.
```

A one-word edit anywhere in this paragraph rewraps every subsequent line,
polluting the diff.

### SEMBR:

```
A good meeting note opens with the decision,
names the owner of every follow-up action with a due date,
and closes with the open questions that need another meeting or an async answer —
a wall of prose without these three anchors is a leading cause of the same topic being re-litigated the following week.
```

Same rendered output. Note what the SEMBR version does *not* do:

- It does **not** break the short coordination inside `names the owner of every follow-up action with a due date` — the phrase is tight and reads fine inline (rule 4).
- It does **not** break before the em-dash parenthetical's short tail once it's already started on its own line (rule 3).
- It **does** break between the three independent clauses joined by commas, because each is long and each conveys a distinct idea (rule 2).

A targeted edit — e.g., changing `due date` to `target date` — touches exactly one line.

## Cross-references

- sembr.org — the original convention.
- Apply SEMBR to every `.md` file you edit in this folder, including this
  one.
