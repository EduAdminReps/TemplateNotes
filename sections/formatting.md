# Formatting cheatsheet

Pandoc markdown supports more than CommonMark.
The constructs below round-trip cleanly to both PDF and DOCX.

## Inline

*emphasis*,
**strong**,
`inline code`,
[a link](https://pandoc.org),
a footnote.[^1]

[^1]: Footnotes work in both PDF and DOCX.

## Lists

- Bulleted item one.
- Bulleted item two,
  with a wrapped continuation.

1. Numbered item one.
2. Numbered item two.

Definition list:

Term
  ~ Definition of the term.

Task list:

- [x] Completed task.
- [ ] Open task.

## Block quote

> A short quoted passage.
> Multi-line quotes render as a single block.

## Table

| Column A | Column B | Notes                       |
| -------- | -------- | --------------------------- |
| alpha    | 1        | First row.                  |
| beta     | 2        | Second row.                 |
| gamma    | 3        | Third row.                  |

Table: Caption for the table above.

## Code block

```python
def greet(name: str) -> str:
    return f"Hello, {name}!"
```

## Image

<!-- Drop files into figures/ and reference them like so: -->
<!-- ![Caption.](figures/example.png){width=60%} -->

## Math

Inline math: $a^2 + b^2 = c^2$.

Display math:

$$
\int_0^1 x^2 \, dx = \frac{1}{3}.
$$

Math renders natively in PDF.
In DOCX,
Pandoc converts it to Office Math (OMML).
