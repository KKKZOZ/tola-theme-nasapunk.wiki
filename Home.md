**NASApunk** is a blog theme for [Tola](https://github.com/tola-rs/tola-ssg). You write posts in Typst; figures, diagrams and math render as inline SVG in the theme colours, by day and by night.

> [!IMPORTANT]
> Tola [0.8.2](https://github.com/tola-rs/tola-ssg/releases/tag/v0.8.2) or newer only. The last version for Tola 0.8.0 and 0.8.1 is commit [`e83ec75`](https://github.com/KKKZOZ/tola-theme-nasapunk/tree/e83ec75); this wiki no longer covers it.

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-overview.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-overview.png" width="747" alt="Your tola.toml, content and assets go through tola build with the nasapunk module; out come pages, listings, feed and sitemap, a search index, files for agents and preview cards"></picture>

You edit the files on the left. The theme is a Tola module that `tola update nasapunk` replaces, so your files are never touched. To install it, follow [Quick start](https://github.com/KKKZOZ/tola-theme-nasapunk#quick-start) in the README.

| Page | What it covers |
| --- | --- |
| [Configuration](Configuration) | Options in `tola.toml`, `site.typ`, colours, search, fonts, files for agents |
| [Writing Posts](Writing-Posts) | Files and URLs, `tola-meta` fields, series, math, symbols, references, papers |
| [Components](Components) | Callouts, folds, Q&A, columns, terms, diagrams, CeTZ figures |
| [Keyboard Shortcuts](Keyboard-Shortcuts) | The search, command and section palette |
| [Deployment](Deployment) | GitHub Pages and other hosts, sub-path sites |
| [Project Structure](Project-Structure) | What each file and folder does |

The [live demo](https://kkkzoz.github.io/tola-theme-nasapunk/) doubles as a tutorial: each post in the [Theme Tour](https://kkkzoz.github.io/tola-theme-nasapunk/series/) shows the Typst source of every example above what it renders.
