Components are Typst functions the theme exports from `@tola-modules/nasapunk:0.0.0` (`nasapunk` is the alias your `tola.toml` gives the theme). Import the ones a post uses at its top.

<img src="https://raw.githubusercontent.com/KKKZOZ/tola-theme-nasapunk/main/docs/features/callouts.png" width="560" alt="Four callouts at night: note, info, caution, and a custom title">

| Source (theme `utils/`) | Provides |
| --- | --- |
| `utils/ui.typ` | `callout`, `hint`, `fold`, `qa`, `term`, `symbols`, `img`, `gallery`, `cols`, `xref`, `related`, `demo` |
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

`fold` hides a panel under a title the reader clicks to open: an answer, a long listing. `title` defaults to `Details`; `open: true` starts it open.

```typst
#import "@tola-modules/nasapunk:0.0.0": fold

#fold(title: [Show the answer])[It is 42.]

#fold(title: [Full config], open: true)[
  ...
]
```

## Questions and answers

`qa` sets one question with its answer folded under it, for the questions a reader is likely to ask after a section. The question sits on a warm tint, the answer under it on the page, framed by an orange rule on the left; a click on the question opens it. Blocks on a page are tagged Q01, Q02, ... in order, and blocks that follow each other join into one frame. `open: true` starts the answer open; `tag` replaces the number with your own label.

```typst
#import "@tola-modules/nasapunk:0.0.0": qa

#qa[Does `tola dev` rebuild the whole site on every save?][
  No. It rebuilds the pages that depend on the changed file.
]

#qa(open: true)[Why does a broken anchor fail the build?][
  A link to a missing section only shows up when a reader clicks it.
]
```

## Columns

`cols` sets blocks side by side, such as two versions of the same code; on screens 600px wide or less they stack. Each block is a trailing `[...]`.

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

- `labels`: one per block, in order; `none` leaves a block unlabelled. A count that doesn't match fails the build.
- `columns`: blocks per row; by default all share one row.
- For images, use `gallery`, a numbered figure with a caption.

## Terms

`term` explains a word where it first appears: the word gets a dotted underline, hovering previews the definition, and the post ends with a "Terms" list. On touch screens the word links to that list.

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

- `image`: a site-absolute picture above the definition; `credit`: an attribution under it.
- A term never defined on the page, or defined twice, fails the build.
- For the symbols in formulas, use `symbols` ([Writing Posts](Writing-Posts#explaining-symbols)).

## Examples with source

Each Theme Tour post on the live demo shows the Typst source of every example, then what it renders.

<img src="https://raw.githubusercontent.com/KKKZOZ/tola-theme-nasapunk/main/docs/features/figures.png" width="560" alt="A CeTZ figure from Tour 03">

| Topic | Post | Source |
| --- | --- | --- |
| Callouts, hints, folds, questions and answers, footnotes, terms, series | [Tour 01](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/01-callouts/) | `content/posts/theme-tour/01-callouts.typ` |
| `flow`, `flows`, `diagram` with routed edges and notes, `timeline`, with signatures | [Tour 02](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/02-diagrams/) | `content/posts/theme-tour/02-diagrams.typ` |
| Complete CeTZ figures, and every figure helper with its signature | [Tour 03](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/03-cetz-figures/) | `content/posts/theme-tour/03-cetz-figures.typ` |
| Typography, lists, callouts, hints, columns, links, images, tables | [Tour 04](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/04-style-reference/) | `content/posts/theme-tour/04-style-reference.typ` |
| Math, `mi` / `mitex`, copying as LaTeX, explaining symbols | [Tour 05](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/05-math/) | `content/posts/theme-tour/05-math.typ` |
| Notes on a paper, the Reading page | [Tour 07](https://kkkzoz.github.io/tola-theme-nasapunk/posts/theme-tour/07-paper-notes/) | `content/posts/theme-tour/07-paper-notes.typ` |

## Showing source in your own posts

`demo`, which the tour uses, prints a raw block as source and then evaluates it, so the two cannot drift apart.

````typst
#import "@tola-modules/nasapunk:0.0.0": callout, demo
#let demo = demo.with(scope: (callout: callout))

#demo(```typst
#import "@tola-modules/nasapunk:0.0.0": callout
#callout(kind: "info")[Shown as source, then rendered.]
```)
````

- `#import` lines in the source are shown, not run (evaluated code cannot read files): pass the names through `scope`.
- `fold: true` shows the output first, with the source folded under it, for long drawings.
