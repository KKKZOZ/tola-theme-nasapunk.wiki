## Files and URLs

Every `.typ` file under `content/posts/` is a post, published at the URL its path suggests: `content/posts/notes/cache.typ` → `/posts/notes/cache/`.

Files under `content/lab/` use the post layout but stay out of the post list, for test pages.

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

Headings are `=` for a section and `==` for a subsection; sections are numbered and listed in the table of contents, with the figures and tables that have a caption under them. The [Style Reference](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/04-style-reference/) post shows every element the theme styles, each with its source.

## `tola-meta` fields

| Field | Type | Notes |
| --- | --- | --- |
| `title` | string | Required. |
| `date` | `"YYYY-MM-DD"` | Without a date, the file is published but left out of the post list. |
| `updated` | `"YYYY-MM-DD"` | Date of the last revision: shown under the title, and used by the sitemap and feed. |
| `summary` | string | Post list, search results, Open Graph. |
| `tags` | string or array | Shown as chips; collected on `/tags/`. |
| `image` | string | Preview image when the post is shared, in place of the one `social-image` gives (see [Configuration](Configuration#preview-images)): a file your site publishes from `assets/` (`"/assets/images/cover.png"`) or an absolute URL. A missing file fails the build. |
| `weight` | integer | Home page order: lower comes first, posts with equal weight newest first. The default is 100 (0, which Hugo treats as unset, counts as 100 too), so `weight: 1` pins a post to the top and `weight: 200` sinks it. Other listings stay in date order. |
| `series` | string | Posts with the same name form a series (see below). |
| `part` | integer | Position in the series: numbered parts come first, in number order, then the rest by date. The numbers need not be consecutive. |
| `draft` | bool | Drafts are not published; links to them render as plain text. |
| `toc-depth` | integer | Deepest heading level numbered and listed in this post's table of contents, in place of the `toc-depth` option: `3` numbers `===` headings as `1.1.1`. |

## Series

Posts that share a `series` name form a series. Each part gets a series box under the title (part n of m, the parts before and after it, and the full list), and `/series/` lists every series.

- A series needs two parts before the box appears.
- Parts run oldest first unless numbered with `part`.
- A leading tag such as `[Tour 01]` is dropped from titles in the box and on `/series/`, which name the series already.

## Math

Write Typst's own math between dollar signs, or LaTeX with `mi` (inline) and `mitex` (display), both exported by the theme. Selecting text around a formula and copying it gives LaTeX: a `mi` / `mitex` formula copies as the LaTeX you wrote, and Typst math as equivalent LaTeX rebuilt from the formula. [Tour 05](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/05-math/) has the details.

A few formulas have parts LaTeX has no counterpart for (a `box`, stacked font styles, a matrix `augment`, ...). They copy as `\text{[unsupported formula]}`. While `tola dev` runs, the `math-check` hook lists each one as a warning after every rebuild, at its line in the source:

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

The site still builds and updates, and `tola build` skips the check, so a deployment is never held up. `math-check = false` under `[modules.nasapunk.options]` turns the check off. To make a formula copy cleanly, rewrite it with `mi` / `mitex`. A post that shows such formulas on purpose, as the example post `content/posts/theme-tour/05-math.typ` does, opts out with a line of its own anywhere in the source:

```typst
// math-check: ignore
```

The report finds each formula's line even where the page and the source differ: formulas rendered by `demo` or `eval`, in footnotes and terms, or in headings (reported once, not again for the table of contents).

## References

A post cites works with Typst's own bibliography. Keep them in a `.bib` file (or a Hayagriva `.yml`) beside the post, cite with `@key`, and end the post with `#bibliography`:

```typst
Information can be measured @shannon1948, and so can the cost of an algorithm @knuth1997[ch. 1].

#bibliography("refs.bib")
```

- A citation shows as `[1]` and links to its work in the "References" list under the text; hovering it shows the work. The number in the list leads back to the first citation.
- `#cite(<key>, form: "prose")` names the author in the sentence: "C. E. Shannon [1]".
- Numbers start at 1 on every page. The `bibliography-style` option sets the style for the whole site.
- `#bibliography(full: true)`, which lists works the text does not cite, is not supported: it throws off the numbers of the pages after it.

## What a post gets by itself

- **A document number**, `TN-007`, by publication order (the `doc-prefix` option). The `Cite` button beside it copies the post as a one-line citation; the command palette also copies it as BibTeX, where a numbered post is a `@techreport` of the site.
- **Referenced by**: under its text, a post lists the posts that link to it with `xref`, `related` or a link that starts with `/`. Relative links are not counted.
- **Figures / tables**: under the table of contents, every figure and table that has a caption. Each is reachable at `#figure-2` or `#table-1`, label or not.
