`tola build` writes plain static files, search index included, to `public/`, so any static host works. It needs Tola 0.8.2 or newer.

## GitHub Pages

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-deploy.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-deploy.png" width="747" alt="A push to main runs deploy.yml: install Tola, configure Pages, tola build with the origin and base path, upload public/, deploy; the same file serves a user site and a project site"></picture>

Copy [`.github/workflows/deploy.yml`](https://github.com/KKKZOZ/tola-theme-nasapunk/blob/main/.github/workflows/deploy.yml) into your site's repository, then once:

1. **Settings → Pages → Source**: GitHub Actions.
2. **Settings → Secrets and variables → Actions → Variables**: add `DEPLOY_PAGES` = `true`. Without it the workflow skips, so copies of the template don't deploy before they opt in.
3. Push to `main`.

- Tola comes from its latest release, checked against the release's checksums (`.github/actions/install-tola`).
- The workflow asks GitHub for the site's address and passes it to `tola build`, so one file works for `https://<user>.github.io/` and `https://<user>.github.io/<repo>/`.
- Commit `tola.lock`, so CI builds the same theme commit and packages as your machine.

## Sites under a sub-path

- On GitHub Pages, a project site lives under `/<repo>/` and the workflow sets it for you.
- Elsewhere, set it in `tola.toml`: `[site] base-path = "/blog/"`.
- Links in posts that start with `/` need the prefix too; relative links and `xref` work anywhere. A broken link, image or section anchor fails the build (`[build.references]`), so none slips through.

## Other hosts

Install Tola 0.8.2 or newer, run `tola build`, serve `public/`. The theme's hooks run in the Nushell built into Tola, and the first build downloads Pagefind into `.tola/`. Set `[site] origin` to the public address so the feed, sitemap and link previews carry full URLs.
