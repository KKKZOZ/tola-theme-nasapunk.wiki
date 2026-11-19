Components are Typst functions the theme exports from `@tola-modules/nasapunk:0.0.0` (the alias your `tola.toml` gives the theme; `nasapunk` in these examples). Import the ones a post uses at its top. Their source is in the theme's `utils/`, grouped as below.

| Source | Provides |
| --- | --- |
| `utils/ui.typ` | `callout`, `hint`, `fold`, `term`, `img`, `gallery`, `cols`, `xref`, `related`, `demo` |
| `utils/diagram.typ` | `flow`, `flows`, `n`, `diagram`, `node`, `edge`, `note`, `divider`, `timeline` |
| `utils/cetz.typ` | `cetz`, CeTZ that renders to inline SVG in HTML export |
| `utils/mitex.typ` | MiTeX's `mi` / `mitex` for LaTeX formulas, which copy as the LaTeX you wrote (Typst's own math copies as equivalent LaTeX) |
| `utils/figure.typ` | Theme colours and helpers for detailed CeTZ figures: `pill`, `arrow`, `curve-arrow`, `cells`, `seg`, `legend`, ...; `palette`, the theme colours by name |

```typst
#import "@tola-modules/nasapunk:0.0.0": callout, flow, n, xref

#callout(kind: "success")[The build passed.]

#flow(n[Source], [compile], n([HTML], tone: "accent"))

See #xref("03-cetz-figures") for a full CeTZ example.
```

## Folds

`fold` shuts a panel under its title, for an answer, a long listing or a detail most readers skip. Clicking the title opens it. `title` defaults to `Details`; `open: true` starts it unfolded.

```typst
#import "@tola-modules/nasapunk:0.0.0": fold

#fold(title: [Show the answer])[It is 42.]

#fold(title: [Full config], open: true)[
  ...
]
```

## Columns

`cols` sets blocks side by side, such as two versions of the same code, and stacks them on screens 600px wide or less. Write each block as a trailing `[...]`.

````typst
#import "@tola-modules/nasapunk:0.0.0": cols

#cols(labels: ([Loop], [Built-in]))[
  ```python
  out = set()
  for m in masks:
      out |= m
  ```
][
  ```python
  out = set().union(*masks)
  ```
]

#cols(columns: 2)[A][B][C][D]
````

- `labels` puts one label above each block, in order; `none` in its place leaves that block unlabelled. A different number of labels and blocks fails the build.
- `columns` is how many blocks fit in a row; by default every block shares one row.
- For images, use `gallery`, which is a numbered figure with a caption.

## Terms

`term` explains a word the reader may not know. Give the definition where the word first appears; the word gets a dotted underline, hovering it previews the definition, and the post ends with a "Terms" list after its notes. On touch screens the word links to that list.

```typst
#import "@tola-modules/nasapunk:0.0.0": term

Nodes join one #term("InfiniBand")[A lossless network standard with RDMA built in.] fabric.
Later, #term("InfiniBand") alone links to the same entry.

#term(
  "telemetry",
  image: "/assets/images/telemetry.png",
  alt: "Telemetry curves",
  credit: [Photo: author, CC BY 4.0],
)[Measurements a spacecraft sends home.]
```

- `image` shows a site-absolute picture above the definition; `credit` adds an attribution under it, as CC BY and similar licences ask.
- A term used without a definition anywhere on the page, or defined twice, fails the build.

## Examples with source

Each Theme Tour post on the live demo shows the Typst source of every example, then what it renders. The source of each post is in `content/posts/`.

| Topic | Post | Source |
| --- | --- | --- |
| Callouts, hints, folds, footnotes, terms, series | [Tour 01](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/01-callouts/) | `content/posts/theme-tour/01-callouts.typ` |
| `flow`, `flows`, `diagram` with routed edges and notes, `timeline`, with signatures | [Tour 02](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/02-diagrams/) | `content/posts/theme-tour/02-diagrams.typ` |
| Complete CeTZ figures, and every figure helper with its signature | [Tour 03](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/03-cetz-figures/) | `content/posts/theme-tour/03-cetz-figures.typ` |
| Typography, lists, callouts, hints, columns, links, images, tables | [Tour 04](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/04-style-reference/) | `content/posts/theme-tour/04-style-reference.typ` |
| Math, `mi` / `mitex`, copying as LaTeX | [Tour 05](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/05-math/) | `content/posts/theme-tour/05-math.typ` |

## Showing source in your own posts

`demo` is what the tour uses: it prints a raw block as source, then evaluates the same text below it, so the two cannot drift apart.

````typst
#import "@tola-modules/nasapunk:0.0.0": callout, demo
#let demo = demo.with(scope: (callout: callout))

#demo(```typst
#import "@tola-modules/nasapunk:0.0.0": callout
#callout(kind: "info")[Shown as source, then rendered.]
```)
````

`#import` lines inside the source are shown but not run, because evaluated code cannot read files; pass the names they bring in through `scope`. `fold: true` puts the output first and folds the source under it, for long drawings.
