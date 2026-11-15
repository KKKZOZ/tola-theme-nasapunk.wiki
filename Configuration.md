Your settings live in two files at the site root: `tola.toml` for what Tola itself has a key for, and `config.typ` for the rest. Together with `content/`, they are the only files you need to edit: a newer release of the theme replaces `templates/`, `utils/`, `scripts/` and its own files in `assets/`, and leaves them alone.

## Settings

| What | Where |
| --- | --- |
| Title, author, description, language | `tola.toml` → `[site]` |
| Public address (for the RSS feed, sitemap and link previews) | `tola.toml` → `origin` |
| Sub-path deployment, e.g. `/blog/` | `tola.toml` → `base-path` (see [Deployment](Deployment)) |
| Search language | `tola.toml` → the `search` hook's `command` (see [Search language](#search-language)) |
| Document-number prefix (`TN` → `TN-001`) | `config.typ` → `doc-prefix` |
| Orange code next to the site title | `config.typ` → `mission` |
| Header links | `config.typ` → `nav-items` |
| Footer links (GitHub, email, Mastodon, ...) | `config.typ` → `social-links` |
| Width of the text column (header, listings and posts) | `config.typ` → `content-width` |
| Posts per home page (older ones on `/page/2/`, `/page/3/`, …) | `config.typ` → `posts-per-page` |
| Heading levels in the table of contents | `config.typ` → `toc-depth` |
| Citation style of references | `config.typ` → `bibliography-style` (`"ieee"` by default; any numbered style Typst knows, or the path of a CSL file) |
| Posts in the RSS feed; full text or summaries | `config.typ` → `feed-size`, `feed-full-text` |
| Preview image for shared links: drawn (`auto`), your own file, or none | `config.typ` → `social-image` (see [Preview images](#preview-images)) |
| Code colours, day and night (any `@tola/code` theme) | `config.typ` → `code-theme`, `code-dark-theme` |
| Font for Chinese, Japanese and Korean text in figures | `config.typ` → `cjk-font` |
| Analytics or other `<head>` additions | `config.typ` → `head-extra` |
| Comments or anything else at the end of each post | `config.typ` → `post-footer-extra` (see [End of post](#end-of-post)) |
| Colours, day and night (pages, figures and the preview image) | `templates/colors.typ` → `colors` (see [Colours](#colours)) |

## Preview images

Link previews (Open Graph and Twitter cards) show the image `social-image` gives:

- `auto`, the default: Typst draws a 1200 × 630 card for the site from its title and description, and one for each post from its title, summary, document number, date and tags. A post's card is published next to it, as `posts/<name>/social.png`.
- `(src: "/assets/…", alt: "…")`: one file under `assets/` for every page.
- `none`: text-only cards.

A post's own `image` field in `tola-meta` wins over all three (see [Writing Posts](Writing-Posts#tola-meta-fields)). Preview images need `origin` in `tola.toml`, as their addresses are absolute.

## End of post

`post-footer-extra` puts content at the end of every post, after the links to the previous and next posts: comments, a newsletter form, a support link. It is a function that takes the post and returns content, or `none` to skip that post. The post is a dictionary with `title`, `output`, `permalink`, `url` (the absolute address, `none` without an origin) and `meta` (its `tola-meta` fields). [Giscus](https://giscus.app) comments, for example:

```typst
#let post-footer-extra = post => html.elem("script", attrs: (
  src: "https://giscus.app/client.js",
  data-repo: "you/your-blog", data-repo-id: "…",
  data-category: "Comments", data-category-id: "…",
  data-mapping: "pathname", data-theme: "preferred_color_scheme",
  crossorigin: "anonymous", async: "",
))
```

To leave comments off some posts, return `none` for them, e.g. `post => if "no-comments" not in post.meta.tags { … }`.

## Colours

Every colour the theme uses is one entry in `templates/colors.typ`: a name with its day and night values, `ink: (rgb("#222a2d"), rgb("#dde2dc"))`, or a single colour for both themes. Change a value there and the pages, the figures and the preview image all follow.

Each entry becomes a CSS custom property, `--ink`, which `assets/styles/site.css` uses, and `palette.ink` in Typst for drawings. Figures, diagrams and math are inline SVG drawn in the day colours; every page maps each day value back to its night value, so a drawing follows the day / night switch without a dark version. A colour of your own in a figure keeps its value in both themes until you add it to `colors` with a night value.

## Search language

Search detects the language from each page's `lang`, which follows `[site] language`. For a site written mostly in one language, such as Chinese, name it after the script in the `search` hook in `tola.toml`:

```toml
command = ["node", "scripts/search-index.mjs", "zh"]
```

## Fonts

Body text is IBM Plex Mono and headings are Rajdhani, both self-hosted from `assets/webfonts/`. Figures and the preview image drawn by Typst use the same two fonts from `typst-fonts/`, so they look the same on every build machine.

Chinese, Japanese and Korean text falls back to the system font, in pages and in figures. For Chinese, the theme recommends [Sarasa Gothic SC](https://github.com/be5invis/Sarasa-Gothic/releases) (更纱黑体): install it on the build machine and set `cjk-font = "Sarasa Gothic SC"` in `config.typ`, and figures and the preview image use it too.
