`tola build` writes plain static files, search index included, to `public/`, so any static host works.

## GitHub Pages

The repository ships `.github/workflows/deploy.yml`, which publishes the live demo. In your copy:

1. Set **Settings → Pages → Source** to **GitHub Actions**.
2. Add a repository variable `DEPLOY_PAGES` with the value `true` (**Settings → Secrets and variables → Actions → Variables**). Until then, the workflow skips copies of the template, so they do not deploy before they opt in.
3. Push to `main`.

The workflow asks GitHub for the site's address and passes it to `tola build`, so the same file works for a user site (`https://<user>.github.io/`) and a project site (`https://<user>.github.io/<repo>/`).

## Sites under a sub-path

A project site is served under `/<repo>/` and leaves your user site untouched. Elsewhere, set the sub-path with `base-path` in `tola.toml`, e.g. `base-path = "/blog/"`.

Links in your posts that start with `/` need that prefix too. Relative links and `xref` work anywhere, and the build points out any link it misses: a broken link, image or section anchor fails the build (`[build.references]` in `tola.toml`).

## Other hosts

Run `npm install` and `tola build` on the host (it needs Tola 0.8+ and Node.js for the search index), then serve `public/`. Set `origin` in `tola.toml` to the site's public address so the RSS feed, sitemap and link previews carry full URLs.
