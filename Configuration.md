> [!IMPORTANT]
> NASApunk supports Tola 0.8.2 and newer only. The theme is a Tola module, so everything below is set in your site's `tola.toml` (and, for the two Typst-valued settings, a `site.typ`). The last version for Tola 0.8.0 and 0.8.1, with its root `config.typ`, is commit [`e83ec75`](https://github.com/KKKZOZ/tola-theme-nasapunk/tree/e83ec75).

Your settings live in your site's `tola.toml`: Tola's own keys under `[site]`, `[build]` and so on, and the theme's options under `[modules.nasapunk.options]`. Every option, with its default and notes, is in [`theme/tola-module.toml`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/theme/tola-module.toml); a misspelt option or a value of the wrong kind fails the build with its name. Together with `content/`, `tola.toml` is the only file you need to edit: `tola update nasapunk` replaces the theme and leaves your files alone.

```toml
[modules.nasapunk.options]
doc-prefix = "ABC-TN"
mission = "RESEARCH NOTES"
social-links = [
  { label = "GitHub", url = "https://github.com/you" },
  { label = "Email", url = "mailto:you@example.com" },
]
```

## Settings

| What | Where |
| --- | --- |
| Title, author, description, language | `[site]` → `title`, `authors`, `description`, `language` |
| Public address (for the RSS feed, sitemap and link previews) | `[site]` → `origin` |
| Sub-path deployment, e.g. `/blog/` | `[site]` → `base-path` (see [Deployment](Deployment)) |
| Document-number prefix (`TN` → `TN-001`) | `doc-prefix` |
| Orange code next to the site title | `mission` |
| Header links | `nav` (`{ label, output }`; a page written as `content/projects.typ` publishes at `"projects/index.html"`) |
| Footer links (GitHub, email, Mastodon, ...) | `social-links` (`{ label, url }`, published with `rel="me"`) |
| Width of the text column (header, listings and posts) | `content-width` |
| Posts per home page (older ones on `/page/2/`, `/page/3/`, …) | `posts-per-page` |
| Heading levels numbered and in the table of contents | `toc-depth` (any depth: `01`, `1.1`, `1.1.1`, ...; a post can set its own, see [Writing Posts](Writing-Posts#tola-meta-fields)) |
| Citation style of references | `bibliography-style` (`"ieee"` by default; any numbered style Typst knows, or the path of a CSL file in the site) |
| Posts in the RSS feed; full text or summaries | `feed-size`, `feed-full-text` |
| Preview image for shared links: drawn (`"auto"`), your own file, or none | `social-image` (see [Preview images](#preview-images)) |
| Code colours, day and night (any `@tola/code` theme) | `code-theme`, `code-dark-theme` |
| Font for Chinese, Japanese and Korean text in figures | `cjk-font` (see [Fonts](#fonts)) |
| Search on or off; search language | `search`, `search-language` (see [Search](#search)) |
| Formula check in `tola dev` | `math-check` (see [Writing Posts](Writing-Posts#math)) |
| Each page's Typst source published for AI agents | `publish-sources` (see [Files for agents](#files-for-agents)) |
| Analytics or other `<head>` additions | `head-extra` of `render-site` in `site.typ` (see [Typst-valued settings](#typst-valued-settings)) |
| Comments or anything else at the end of each post | `post-footer-extra` of `render-site` in `site.typ` (see [End of post](#end-of-post)) |
| The favicon, or any other file the theme publishes | `[modules.nasapunk.assets.replace]` (see [Replacing theme files](#replacing-theme-files)) |
| Colours, day and night (pages, figures and the preview image): change the theme's or add your own | `colors` (see [Colours](#colours)) |

Rows without a table name are options under `[modules.nasapunk.options]`.

## Typst-valued settings

Extra `<head>` markup and content under every post are Typst values, which TOML cannot hold. Set `entry = "site.typ"` under `[build]` and pass them to `render-site` in a `site.typ` at the site root:

```typst
#import "@tola-modules/nasapunk:0.0.0": render-site

#render-site(
  head-extra: html.elem("script", attrs: (
    defer: "", src: "https://plausible.io/js/script.js", data-domain: "example.com",
  )),
  post-footer-extra: none,
)
```

Without a `site.typ`, `entry = { module = "nasapunk" }` builds the same site with both left empty. [The demo's `site.typ`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/site.typ) has both, commented out.

## End of post

`post-footer-extra` puts content at the end of every post, after the links to the previous and next posts: comments, a newsletter form, a support link. It is a function that takes the post and returns content, or `none` to skip that post. The post is a dictionary with `title`, `output`, `permalink`, `url` (the absolute address, `none` without an origin) and `meta` (its `tola-meta` fields). [Giscus](https://giscus.app) comments, for example:

```typst
#render-site(post-footer-extra: post => html.elem("script", attrs: (
  src: "https://giscus.app/client.js",
  data-repo: "you/your-blog", data-repo-id: "…",
  data-category: "Comments", data-category-id: "…",
  data-mapping: "pathname", data-theme: "preferred_color_scheme",
  crossorigin: "anonymous", async: "",
)))
```

To leave comments off some posts, return `none` for them, e.g. `post => if "no-comments" not in post.meta.tags { … }`.

## Preview images

Link previews (Open Graph and Twitter cards) show the image `social-image` gives:

- `"auto"`, the default: Typst draws a 1200 × 630 card for the site from its title and description, and one for each post from its title, summary, document number, date and tags. A post's card is published next to it, as `posts/<name>/social.png`.
- `{ src = "/assets/…", alt = "…" }`: one file your site publishes, for every page.
- `"none"`: text-only cards.

A post's own `image` field in `tola-meta` wins over all three (see [Writing Posts](Writing-Posts#tola-meta-fields)). Preview images need `origin` under `[site]`, as their addresses are absolute.

## Replacing theme files

The theme's stylesheets, scripts, web fonts and favicon are published under `/_tola-modules/nasapunk/`. To swap one for a file of your own, keep its name and point it at a file in your site:

```toml
[modules.nasapunk.assets.replace]
"favicon.svg" = "assets/favicon.svg"
```

## Colours

Every colour the theme uses is one entry in [`theme/templates/colors.typ`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/theme/templates/colors.typ): a name with its day and night values, `ink: (rgb("#222a2d"), rgb("#dde2dc"))`, or a single colour for both themes. The `colors` option changes them from `tola.toml`, as `"#rrggbb"` for both themes or `["#day", "#night"]`:

```toml
[modules.nasapunk.options.colors]
orange = ["#c04a1c", "#e8814f"]      # a theme colour: replaced
sand = ["#f5e6cb", "#3d3220"]        # a new name: added for your figures
```

A theme colour's name replaces it, and the pages, the figures and the preview image all follow. A new name adds a colour for your own figures: `palette.sand` in Typst and `var(--sand)` in CSS, switched for the night theme like the theme's own.

Each entry becomes a CSS custom property, `--ink`, which `theme/assets/styles/site.css` uses, and `palette.ink` in Typst for drawings. Figures, diagrams and math are inline SVG drawn in the day colours; every page maps each day value back to its night value, so a drawing follows the day / night switch without a dark version. A colour of your own in a figure keeps its value in both themes until you add it to `colors` with a night value.

The theme draws formulas in the day `ink`; on the page they take the surrounding text colour, so they stay legible at night and in inverted table headers.

## Search

Full-text search uses [Pagefind](https://pagefind.app). The theme's `search` hook downloads Pagefind's latest release into `.tola/` on the first build (about 50 MB, checked against the release's SHA-256), so neither Node.js nor npm is needed. `tola dev` skips the index so saves reload at once; `tola build`, `tola preview` and `tola check` build it. `search = false` drops the hook and the `/search/` page.

Search detects the language from each page's `lang`, which follows `[site] language`. For a site written mostly in one language, such as Chinese, set it for the whole site:

```toml
[modules.nasapunk.options]
search-language = "zh"
```

## Files for agents

AI agents and other programs that read the site get two plain-text files besides the HTML, which draws formulas and figures as SVG they cannot read:

- `/llms.txt`, an index of the site in the [llms.txt](https://llmstxt.org) format: every post, newest first, with its summary, date, series and tags, then the other pages. Links are absolute when `[site] origin` is set.
- Each page's Typst source, published as written beside its HTML: `content/posts/x.typ` at `/posts/x/index.typ.txt`. Formulas stay Typst math and figures CeTZ code. Each page links to its source from `<head>` (`<link rel="alternate" type="text/plain">`), and `/llms.txt` links to the sources rather than the pages. The `.txt` extension makes hosts such as GitHub Pages serve it as text; they send an unknown `.typ` as a download.

Drafts and `lab/` pages are left out of both. A source is published whole, comments included, so keep notes you don't want public out of it, or turn sources off; `/llms.txt` then links to the pages:

```toml
[modules.nasapunk.options]
publish-sources = false
```

Files a post reads or includes (a `refs.bib`, data, a shared `.typ`) are not published with it.

## Fonts

Body text is IBM Plex Mono and headings are Rajdhani, both self-hosted. Figures and the preview image drawn by Typst use the same two fonts, which ship with the theme in `theme/typst-fonts/` and are selected by `[typst.fonts] modules = ["nasapunk"]`, so they look the same on every build machine.

Chinese, Japanese and Korean text falls back to the system font: in pages always, in figures unless you add a font for it. The theme publishes [Sarasa Gothic SC](https://github.com/be5invis/Sarasa-Gothic) (更纱黑体) as a font module; add it to `tola.toml`:

```toml
[modules.cjk]
tarball = { url = "https://github.com/KKKZOZ/tola-theme-nasapunk/releases/download/sarasa-1.0.43/nasapunk-cjk.tar.gz" }

[modules.nasapunk.options]
cjk-font = "Sarasa Gothic SC"

[typst.fonts]
modules = ["nasapunk", "cjk"]
```

The first build downloads it once (about 32 MB) and `tola.lock` pins it. A font installed on the build machine works too: set only `cjk-font` to its name, and keep `system = true` under `[typst.fonts]`.
