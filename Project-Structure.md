The repository is the demo site; the theme itself is the Tola module in `theme/`. A site that installs the theme as a module has only the top-level files, and Tola fetches `theme/` from Git into its cache.

```
├── tola.toml             site settings and the theme's options
├── tola.lock             pinned theme commit and Typst packages
├── site.typ              optional site program, for Typst-valued settings
├── content/
│   ├── posts/            example posts
│   └── about.typ
├── theme/                the theme module
│   ├── tola-module.toml  options with defaults, assets, hooks, initializer
│   ├── lib.typ           public API: render-site and the components
│   ├── site.typ          default site program: render-site()
│   ├── config.typ        reads and checks the options
│   ├── templates/        layouts, header and footer, listings
│   │   ├── agents.typ    llms.txt and each page's Typst source, for AI agents
│   │   ├── colors.typ    every colour, by day and by night
│   │   ├── feeds.typ     RSS feed, sitemap and robots.txt
│   │   └── social.typ    preview images for shared links: the site's and each post's
│   ├── utils/            components for posts (see Components)
│   ├── assets/
│   │   ├── styles/site.css   all styles, print included; colours come from templates/colors.typ
│   │   ├── scripts/      theme toggle, search, keyboard palette, copy buttons, footnote and term previews, zoom, formula line breaks, print set-up
│   │   └── webfonts/     IBM Plex Mono and Rajdhani, Latin subsets
│   ├── typst-fonts/      IBM Plex Mono and Rajdhani for figures
│   ├── scripts/          Nushell build hooks: search index (Pagefind), formula check in tola dev
│   ├── tools/init.nu     initializer behind `tola init --from`
│   └── tests/            cases for formulas copied as LaTeX: `node theme/tests/test-latex.mjs`, needs the Typst CLI
├── cjk/                  Sarasa Gothic SC font module, released by CI
└── .github/workflows/    build check on every supported Tola release, GitHub Pages deployment, font module release
```

See [Components](Components) for what `theme/lib.typ` exports to posts, and [Configuration](Configuration) for the options in `theme/tola-module.toml`. `tola.toml`, `site.typ` and `content/` are yours; `theme/` is the theme, which `tola update nasapunk` replaces.
