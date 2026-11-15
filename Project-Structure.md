```
├── config.typ            your settings that tola.toml has no key for
├── site.typ              site program: emits every page
├── tola.toml             site settings
├── typst-fonts/          IBM Plex Mono and Rajdhani for figures
├── scripts/              build hooks: search index (Pagefind), formula check in tola dev; test runner
├── templates/            layouts, header and footer, listings
│   ├── colors.typ        every colour, by day and by night
│   ├── feeds.typ         RSS feed, sitemap and robots.txt
│   └── social.typ        preview images for shared links: the site's and each post's
├── utils/                components for posts (see Components)
├── assets/
│   ├── styles/site.css   all styles, print included; colours come from templates/colors.typ
│   ├── scripts/          theme toggle, search, keyboard palette, copy buttons, footnote and term previews, zoom, formula line breaks, print set-up
│   └── webfonts/         IBM Plex Mono and Rajdhani, Latin subsets
├── content/
│   ├── posts/            example posts
│   └── about.typ
├── tests/latex.typ       cases for formulas copied as LaTeX: `npm test`, needs the Typst CLI
└── .github/workflows/    build check, tests and GitHub Pages deployment
```

See [Components](Components) for what each module in `utils/` provides, and [Configuration](Configuration) for the settings in `tola.toml` and `config.typ`. Those two files and `content/` are yours; the rest is the theme, which a newer release replaces.
