## Files and URLs

| File | Published at | In the post list |
| --- | --- | --- |
| `content/posts/cache.typ` | `/posts/cache/` | yes, once it has a `date` |
| `content/posts/notes/cache.typ` | `/posts/notes/cache/` | yes, once it has a `date` |
| `content/about.typ` | `/about/` | no: a plain page |
| `content/lab/test.typ` | `/lab/test/` | no: post layout, for test pages |
| any file with `draft: true` | not published | no |

## A post

```typst
#import "@tola/source:0.0.0": tola-meta
#import "@tola-modules/nasapunk:0.0.0": callout

#tola-meta((
  title: "Cache Coherence Notes",
  date: "2026-10-18",
  summary: "One line for the post list, search results and link previews.",
  tags: ("systems", "notes"),
  series: "Theme Tour",
))

= First section

#callout(kind: "warning")[Check the cache before trusting latency numbers.]
```

`=` is a section, `==` a subsection. Sections are numbered and listed in the table of contents, with captioned figures and tables under them. The [Style Reference](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/04-style-reference/) post shows every element the theme styles, with its source.

## `tola-meta` fields

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-post-anatomy.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-post-anatomy.png" width="747" alt="The tola-meta block of a post, each field numbered, and the same numbers on the page where each shows: title, summary, tags, date, revised date, series and part, contents"></picture>

| Field | Type | Notes |
| --- | --- | --- |
| `title` | string | Required. |
| `date` | `"YYYY-MM-DD"` | Without one, the file is published but not listed. |
| `updated` | `"YYYY-MM-DD"` | Last revision: shown as Revised; the sitemap and feed use it. |
| `summary` | string | Post list (three lines at most), search results, link previews. |
| `tags` | string or array | Chips under the title; collected on `/tags/`, whose directory folds the tags with a single post when there are more than nine. |
| `series` | string | Posts with the same name form a [series](#series). |
| `part` | integer | Order in the series: numbered parts first, then the rest by date. Gaps are fine. |
| `toc-depth` | integer | Deepest heading level numbered and listed, for this post: `3` numbers `===` as `1.1.1`. |
| `weight` | integer | Home page order, lower first; default 100 (0 counts as 100). `1` pins a post to the top, `200` sinks it. Other listings stay by date. |
| `image` | string | Preview image when shared, in place of [`social-image`](Configuration#preview-images): `"/assets/images/cover.png"` or a URL. A missing file fails the build. |
| `draft` | bool | Not published; links to it render as plain text. |

## Series

- Posts that share a `series` name form one; `/series/` lists them all.
- Each part gets a box under its title: part n of m, a track lit up to it, the parts before and after, the full list. It appears once a series has two parts, and the home page then names the series beside the date. Each series has its own [colour](Configuration#colours).
- Parts run oldest first unless numbered with `part`.
- A leading tag such as `[Tour 01]` is dropped from titles in the box and on `/series/`.

## Math

- Typst math between dollar signs, or LaTeX with `mi` (inline) and `mitex` (display), both exported by the theme.
- Copying text around a formula gives LaTeX: `mi` / `mitex` copy as written, Typst math as equivalent LaTeX. [Tour 05](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/05-math/) has the details.
- A few formulas have no LaTeX counterpart (a `box`, stacked font styles, a matrix `augment`, …) and copy as `\text{[unsupported formula]}`. Under `tola dev`, the `math-check` hook warns about each, at its line in the source:

```text
warning[hook:after-publish:nasapunk.math-check: math-check]: formula cannot copy as LaTeX
 =   ┌─ content/posts/my-post.typ:12:1
     │
  12 │ $x + #box(stroke: .5pt, inset: 2pt)[$y$]$, boxed.
     │ ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ no LaTeX for box
     │
 = it copies as \text{[unsupported formula]}
 = help: write it with `mi` / `mitex` to copy as written, or put `// math-check: ignore` in the source to leave the page out
```

- The site still builds, and `tola build` skips the check, so deploys are never held up.
- Fix a formula by rewriting it with `mi` / `mitex`. A post that shows such formulas on purpose opts out with a line `// math-check: ignore` anywhere in its source; `math-check = false` turns the check off for the site.
- The line is found even when the page and the source differ: `demo` or `eval` output, footnotes, terms, headings.

## References

Keep the works in a `.bib` (or Hayagriva `.yml`) beside the post, cite with `@key`, end with `#bibliography`:

```typst
Information can be measured @shannon1948, and so can the cost of an algorithm @knuth1997[ch. 1].

#bibliography("refs.bib")
```

- A citation shows as `[1]`, links to the References list, and previews the work on hover. The number in the list leads back.
- `#cite(<key>, form: "prose")` names the author: "C. E. Shannon [1]".
- Numbers restart on every page. `bibliography-style` sets the style for the site.
- `#bibliography(full: true)` is not supported: it throws off the numbers of the pages after it.

### arXiv papers

With `arxiv = true` under `[modules.nasapunk.options]`, a plain link to an arXiv paper needs no `.bib`:

```typst
Repeated sampling raises coverage (#link("https://arxiv.org/abs/2407.21787")[arXiv 2407.21787]).
A link without text reads "arXiv 2203.15556": https://arxiv.org/abs/2203.15556
```

- The link keeps its text, gets a dotted underline like a term, and previews the paper on hover: title, authors, year and the first lines of the abstract. A click on the abstract, or on Full abstract under it, opens it in full in a wider popover, which stays open for reading and selecting until a click outside it or Escape. It leads to the paper's entry under "References" after the text; the entry links to arXiv, and its ↩ back to the first citation.
- `/abs/`, `/pdf/` and `/html/` links all count, with or without a version (`v2`).
- Papers are listed in the order they are first cited. A page that also has a `#bibliography` titles this list "arXiv papers".
- Before each build the `arxiv` hook reads `content/**/*.typ` for such links and keeps the papers' metadata in `data/arxiv.json` in the site. It asks the arXiv API only for papers not in the file yet, so most builds make no request. Commit the file: builds without network still show the papers it holds.
- A paper the hook could not fetch (no network, a mistyped id) stays a plain link; the hook warns, and the build goes on.
- Links in files outside `content/`, such as figure files, are not read and stay plain links.

## What a post gets by itself

- **A document number**, `TN-007`, in publication order (`doc-prefix`). `Cite` beside it copies a one-line citation; the palette also copies BibTeX (a `@techreport` of the site).
- **Referenced by**: under the text, the posts that link here with `xref`, `related` or a link starting with `/`. Relative links don't count.
- **Figures / tables**: under the table of contents, every captioned figure and table, each reachable at `#figure-2` or `#table-1`.
