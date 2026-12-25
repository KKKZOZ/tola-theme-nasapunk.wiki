Everything is set in your site's `tola.toml`: Tola's own keys under `[site]`, and the theme's options under `[modules.nasapunk.options]`. Defaults, with notes, are in [`theme/tola-module.toml`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/theme/tola-module.toml). A misspelt option, or a value of the wrong kind, fails the build with its name.

```toml
[modules.nasapunk.options]
doc-prefix = "ABC-TN"
mission = "RESEARCH NOTES"
social-links = [
  { label = "GitHub", url = "https://github.com/you" },
  { label = "Email", url = "mailto:you@example.com" },
]
```

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-site-options.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-site-options.png" width="596" alt="A post page labelled with the options that change each part: site title, mission, nav, authors, doc-prefix, toc-depth, post-footer-extra, social-links, content-width"></picture>

## Settings

Rows without a table name are options under `[modules.nasapunk.options]`.

| What | Where |
| --- | --- |
| Title, author, description, language | `[site]` → `title`, `authors`, `description`, `language` |
| Public address (feed, sitemap, link previews) | `[site]` → `origin` |
| Sub-path, e.g. `/blog/` | `[site]` → `base-path` ([Deployment](Deployment)) |
| Document numbers (`TN` → `TN-001`) | `doc-prefix` |
| Orange code by the site title | `mission` |
| Header links | `nav`: `{ label, output }`; `content/projects.typ` publishes at `"projects/index.html"`. Reading shows only on a site that has papers to list ([Writing Posts](Writing-Posts#papers)) |
| Footer links | `social-links`: `{ label, url }`, published with `rel="me"` |
| Width of the text column | `content-width` |
| Posts per home page (then `/page/2/`, …) | `posts-per-page` |
| Heading levels numbered and in the table of contents | `toc-depth`; a post can set its own ([Writing Posts](Writing-Posts#tola-meta-fields)) |
| Citation style | `bibliography-style`: `"ieee"`, any numbered style Typst knows, or a CSL file in the site |
| Details of arXiv papers, for links to them and for posts about them | `arxiv`, off by default ([Writing Posts](Writing-Posts#arxiv-papers)) |
| RSS feed: how many posts, full text or summaries | `feed-size`, `feed-full-text` |
| Link preview image | `social-image` ([Preview images](#preview-images)) |
| Code colours, day and night | `code-theme`, `code-dark-theme`: `"nasapunk"` (default) or any `@tola/code` theme ([Colours](#colours)) |
| Font for CJK text in figures | `cjk-font` ([Fonts](#fonts)) |
| Search; its language | `search`, `search-language` ([Search](#search)) |
| Formula check in `tola dev` | `math-check` ([Writing Posts](Writing-Posts#math)) |
| Typst sources for AI agents | `publish-sources` ([Files for agents](#files-for-agents)) |
| Theme colours, or new ones | `colors` ([Colours](#colours)) |
| Analytics, other `<head>` markup | `head-extra` in `site.typ` ([below](#typst-valued-settings)) |
| Comments under each post | `post-footer-extra` in `site.typ` ([below](#end-of-post)) |
| The favicon, or any theme file | `[modules.nasapunk.assets.replace]` ([below](#replacing-theme-files)) |

## Typst-valued settings

Two settings are Typst values, which TOML cannot hold. Set `entry = "site.typ"` under `[build]` and pass them to `render-site` in a `site.typ` at the site root:

```typst
#import "@tola-modules/nasapunk:0.0.0": render-site

#render-site(
  head-extra: html.elem("script", attrs: (
    defer: "", src: "https://plausible.io/js/script.js", data-domain: "example.com",
  )),
  post-footer-extra: none,
)
```

Without a `site.typ`, `entry = { module = "nasapunk" }` builds the same site with both empty. [The demo's `site.typ`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/site.typ) has both, commented out.

## End of post

`post-footer-extra` is a function from a post to the content placed after its previous / next links, or `none` to skip that post. The post is a dictionary: `title`, `output`, `permalink`, `url` (absolute; `none` without an origin) and `meta` (its `tola-meta` fields). [Giscus](https://giscus.app) comments:

```typst
#render-site(post-footer-extra: post => html.elem("script", attrs: (
  src: "https://giscus.app/client.js",
  data-repo: "you/your-blog", data-repo-id: "…",
  data-category: "Comments", data-category-id: "…",
  data-mapping: "pathname", data-theme: "preferred_color_scheme",
  crossorigin: "anonymous", async: "",
)))
```

To skip some posts: `post => if "no-comments" not in post.meta.tags { … }`.

## Preview images

What `social-image` puts in link previews (Open Graph, Twitter cards):

| Value | Image |
| --- | --- |
| `"auto"` (default) | Drawn by Typst at 1200 × 630: one for the site, one per post (title, summary, number, date, tags) at `posts/<name>/social.png` |
| `{ src = "/assets/…", alt = "…" }` | One file of yours, for every page |
| `"none"` | Text-only cards |

A post's own `image` field wins over all three. Preview images need `[site] origin`, as their addresses are absolute.

## Replacing theme files

The theme's stylesheets, scripts, fonts and favicon are published under `/_tola-modules/nasapunk/`. Swap one by name for a file of yours:

```toml
[modules.nasapunk.assets.replace]
"favicon.svg" = "assets/favicon.svg"
```

## Colours

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-colors.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-colors.png" width="652" alt="The theme's main colours, each swatch split into its day and night value"></picture>

Every colour is one entry in [`theme/templates/colors.typ`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/theme/templates/colors.typ), with a day and a night value. Change them, or add your own, with `colors`: `"#rrggbb"` for both themes, or `["#day", "#night"]`.

```toml
[modules.nasapunk.options.colors]
orange = ["#c04a1c", "#e8814f"]      # a theme colour: replaced
sand = ["#f5e6cb", "#3d3220"]        # a new name: added for your figures
```

- A theme colour you replace changes everywhere: pages, code, figures, preview images.
- Code is coloured from the same list: `emphasis` for keywords, `blue` for functions and keys, `warning` for strings, `success` for numbers and types, `muted` for comments. For the colours used before, set `code-theme = "auto"` and `code-dark-theme = "github-dark"`.
- Each series has a colour, shown on its card, in the series box of its posts and beside them on the home page: `series-1` to `series-5`, taken in turn by the date of the series' first post. They are used for blocks, never for text. With `recent-posts` set, only the posts built count, so colours can differ from the full site.
- A new name is `palette.sand` in Typst and `var(--sand)` in CSS, and switches at night like the theme's own.
- Figures are drawn in day colours; each page maps every day value to its night value, so one drawing serves both themes. A colour not in `colors` keeps its value at night.
- Formulas take the colour of the text around them.

## Search

Full-text search uses [Pagefind](https://pagefind.app).

- The first build downloads it into `.tola/` (about 50 MB, checked against the release's SHA-256). No Node.js or npm needed.
- `tola build`, `tola preview` and `tola check` build the index; `tola dev` skips it, so saves reload at once.
- `search = false` removes the index and the `/search/` page.
- The language comes from each page's `lang` (`[site] language`). For a site mostly in one language, say Chinese, set it for all pages:

```toml
[modules.nasapunk.options]
search-language = "zh"
```

## Files for agents

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-agents.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-agents.png" width="615" alt="An AI agent reads /llms.txt, which links to each post's Typst source; a page links to its source from its head. Reading the HTML instead loses formulas and figures"></picture>

The HTML draws formulas and figures as SVG, which agents lose when they extract text. So the site also publishes:

- **`/llms.txt`**: an index in the [llms.txt](https://llmstxt.org) format, every post newest first with summary, date, series and tags, then the other pages. Absolute links when `origin` is set.
- **Each page's Typst source**, as written, beside its HTML: `content/posts/x.typ` → `/posts/x/index.typ.txt`. Each page links to it from `<head>`, and the palette can copy it or its link ([Keyboard Shortcuts](Keyboard-Shortcuts)). `.txt` makes hosts serve it as text, not as a download.

Drafts and `lab/` pages are left out. A source is published whole, comments included; to keep sources private (`/llms.txt` then links to the pages):

```toml
[modules.nasapunk.options]
publish-sources = false
```

The `.typ` files a page imports or includes from the site (`#import "/figures/x.typ" as fig`), and the files those import, are appended to its source, each under a header comment with its path:

```typst
// ========================================================================
// /figures/x.typ
// ========================================================================
```

Packages (the theme, `@preview/…`) are left out, and so are files a page only reads, such as a `refs.bib` or data.

## Fonts

- Body text is IBM Plex Mono, headings Rajdhani, both self-hosted.
- Figures and preview images use the same two, which ship in `theme/typst-fonts/` (`[typst.fonts] modules = ["nasapunk"]`), so every build machine draws them alike.
- Chinese, Japanese and Korean text falls back to a system font: always on pages, in figures unless you add one. The theme publishes [Sarasa Gothic SC](https://github.com/be5invis/Sarasa-Gothic) (更纱黑体) as a font module:

```toml
[modules.cjk]
tarball = { url = "https://github.com/KKKZOZ/tola-theme-nasapunk/releases/download/sarasa-1.0.43/nasapunk-cjk.tar.gz" }

[modules.nasapunk.options]
cjk-font = "Sarasa Gothic SC"

[typst.fonts]
modules = ["nasapunk", "cjk"]
```

The first build downloads it once (about 32 MB) and `tola.lock` pins it. A font installed on the build machine works too: set only `cjk-font`, and keep `system = true` under `[typst.fonts]`.
