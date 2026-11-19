`tola build` writes plain static files, search index included, to `public/`, so any static host works. It needs Tola 0.8.2 or newer.

## GitHub Pages

The repository ships `.github/workflows/deploy.yml`, which publishes the live demo; copy it into your site's repository if you installed the theme as a module. Then:

1. Set **Settings → Pages → Source** to **GitHub Actions**.
2. Add a repository variable `DEPLOY_PAGES` with the value `true` (**Settings → Secrets and variables → Actions → Variables**). Until then, the workflow skips copies of the template, so they do not deploy before they opt in.
3. Push to `main`.

The workflow installs the latest Tola release (`.github/actions/install-tola`, which checks the binary against the release's checksums), asks GitHub for the site's address and passes it to `tola build`, so the same file works for a user site (`https://<user>.github.io/`) and a project site (`https://<user>.github.io/<repo>/`). Commit `tola.lock` so CI builds the same theme commit and packages as your machine.

## Sites under a sub-path

A project site is served under `/<repo>/` and leaves your user site untouched. Elsewhere, set the sub-path with `base-path` under `[site]` in `tola.toml`, e.g. `base-path = "/blog/"`.

Links in your posts that start with `/` need that prefix too. Relative links and `xref` work anywhere, and the build points out any link it misses: a broken link, image or section anchor fails the build (`[build.references]` in `tola.toml`).

## Other hosts

Install Tola 0.8.2 or newer on the host and run `tola build`, then serve `public/`. Nothing else is needed: the theme's hooks run in the Nushell built into Tola, and the first build downloads Pagefind into `.tola/`. Set `origin` under `[site]` to the site's public address so the RSS feed, sitemap and link previews carry full URLs.
