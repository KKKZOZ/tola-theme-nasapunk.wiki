Most settings live in two files: `tola.toml` for what Tola itself has a key for, and `templates/config.typ` for the rest.

## Settings

| What | Where |
| --- | --- |
| Title, author, description, language | `tola.toml` → `[site]` |
| Public address (for the RSS feed, sitemap and link previews) | `tola.toml` → `origin` |
| Sub-path deployment, e.g. `/blog/` | `tola.toml` → `base-path` (see [Deployment](Deployment)) |
| Document-number prefix (`TN` → `TN-001`) | `templates/config.typ` → `doc-prefix` |
| Width of the text column (header, listings and posts) | `templates/config.typ` → `content-width` |
| Orange code next to the site title | `templates/config.typ` → `mission` |
| Footer links (GitHub, email, Mastodon, ...) | `templates/config.typ` → `social-links` |
| Preview image for shared links: drawn (`auto`), your own file, or none | `templates/config.typ` → `social-image` |
| Code colours, day and night (any `@tola/code` theme) | `templates/config.typ` → `code-theme`, `code-dark-theme` |
| Font for Chinese, Japanese and Korean text in figures | `templates/config.typ` → `cjk-font` |
| Analytics or other `<head>` additions | `templates/config.typ` → `head-extra` |
| Header links | `templates/layout.typ` → `nav-items` |
| Posts per home page (older ones on `/page/2/`, `/page/3/`, …) | `templates/pages.typ` → `shown` |
| Heading levels in the table of contents | `templates/post.typ` → `toc-depth` |
| Posts in the RSS feed; full text or summaries | `templates/feeds.typ` → `feed-size`, `full-text` |
| Colours, day and night (pages, figures and the preview image) | `templates/colors.typ` → `colors` (see [Colours](#colours)) |
| Search language | `scripts/search-index.mjs` → `forceLanguage` |

## Colours

Every colour the theme uses is one entry in `templates/colors.typ`: a name with its day and night values, `ink: (rgb("#222a2d"), rgb("#dde2dc"))`, or a single colour for both themes. Change a value there and the pages, the figures and the preview image all follow.

Each entry becomes a CSS custom property, `--ink`, which `assets/styles/site.css` uses, and `palette.ink` in Typst for drawings. Figures, diagrams and math are inline SVG drawn in the day colours; every page maps each day value back to its night value, so a drawing follows the day / night switch without a dark version. A colour of your own in a figure keeps its value in both themes until you add it to `colors` with a night value.

## Search language

Search detects the language from `[site] language`. For a site written mostly in Chinese, set `forceLanguage` to `"zh"` in `scripts/search-index.mjs`.

## Fonts

Body text is IBM Plex Mono and headings are Rajdhani, both self-hosted from `assets/webfonts/`. Figures and the preview image drawn by Typst use the same two fonts from `typst-fonts/`, so they look the same on every build machine.

Chinese, Japanese and Korean text falls back to the system font, in pages and in figures. For Chinese, the theme recommends [Sarasa Gothic SC](https://github.com/be5invis/Sarasa-Gothic/releases) (更纱黑体): install it on the build machine and set `cjk-font = "Sarasa Gothic SC"` in `templates/config.typ`, and figures and the preview image use it too.
