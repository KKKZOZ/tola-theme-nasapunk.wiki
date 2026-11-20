// Figures for the NASApunk wiki. Each `fig-*` renders to images/fig-<name>.png
// and images/fig-<name>.night.png; the pages show the one that matches
// GitHub's theme with <picture>. Render from the wiki root with the
// nasapunk-figure skill (it carries the theme's utils/ and colors.typ):
//
//   python3 <skill>/scripts/render.py figures/wiki.typ --format png \
//     --ppi 192 --theme both --out images
//
// The <img> width in the pages is the figure's width in pt × 4/3.
//
// Conventions: files and paths in ink, notes in muted; orange marks the one
// thing each figure is about.

#import "/utils/cetz.typ" as cetz
#import "/utils/figure.typ": arrow, box-swatch, c, curve-arrow, legend, line-swatch, pill, tag, txt

// ============================================================================
// Shared helpers
// ============================================================================

/// A figure: a CeTZ canvas in the theme's figure font.
#let figure-canvas(body) = {
  set text(font: "IBM Plex Mono")
  // Raw text keeps the size of the text around it.
  show raw: set text(size: 1.25em)
  cetz.canvas(length: 1pt, body)
}

/// Small uppercase label, as the theme sets its labels.
#let small(body, fill: c.muted, size: 6.5pt) = text(size: size, weight: 600, tracking: .5pt, fill: fill, upper(body))

/// An option or field and a note under it, aligned to `side`.
#let callout-label(key, note, side: left) = align(side, stack(
  spacing: 3pt,
  text(size: 8pt, weight: 600, fill: c.blue, key),
  txt(size: 7pt, note),
))

// ============================================================================
// A post page, drawn small: the parts options and fields change
// ============================================================================

/// A post page whose text column is `w` wide, from (x0, y0) down. Each part
/// is named `wf-<part>` for arrows: brand, mission, nav, author, title,
/// summary, tags, doc, date, revised, series, toc, extra, footer.
#let post-page(x0, y0, w, header: true, revised: true, footer: true) = {
  import cetz.draw: *
  let x1 = x0 + w
  let pad = 12
  let y = y0
  // Page sheet; its height is set once everything is placed.
  let parts = ()

  if header {
    content((x0, y - 8), text(size: 10.5pt, weight: 700, fill: c.ink, "NASApunk"), anchor: "west", name: "wf-brand")
    content((rel: (7, 0), to: "wf-brand.east"), small("Notes", fill: c.orange), anchor: "west", name: "wf-mission")
    content((x1, y - 8), small("Home  Archive  About"), anchor: "east", name: "wf-nav")
    line((x0, y - 20), (x1, y - 20), stroke: .5pt + c.hair)
    line((x0, y - 20), (x0 + 34, y - 20), stroke: 1pt + c.orange)
    y -= 34
  }

  content((x0, y), small("Post / 2026-10-18", fill: c.orange), anchor: "west")
  content((x1, y), small("Your Name"), anchor: "east", name: "wf-author")
  y -= 15
  content((x0, y), text(size: 12pt, weight: 700, fill: c.ink, "Cache Coherence Notes"), anchor: "west", name: "wf-title")
  y -= 15
  content((x0, y), txt(size: 7pt)[One line for lists, search and previews.], anchor: "west", name: "wf-summary")
  y -= 14
  group(name: "wf-tags", {
    let tx = x0
    for t in ("systems", "notes") {
      content((tx, y), box(stroke: .5pt + c.hair, inset: (x: 3pt, y: 2.5pt), small(t, fill: c.blue)), anchor: "west", name: "chip")
      tx += 7 + 6.5 * .6 * (t.len() + 1) + 6
    }
  })
  y -= 14

  // Document control block: the cells under the title.
  let cells = (
    ("Doc no.", text(fill: c.orange)[TN-007], "wf-doc"),
    ("Date", [2026-10-18], "wf-date"),
    ..if revised { (("Revised", [2026-11-02], "wf-revised"),) },
    ("Est. read", [6 min], "wf-read"),
  )
  let cw = w / cells.len()
  line((x0, y), (x1, y), stroke: 1.2pt + c.ink)
  for (i, (label, value, name)) in cells.enumerate() {
    let cx = x0 + i * cw
    rect((cx, y), (cx + cw, y - 26), stroke: none, name: name)
    if i > 0 { line((cx, y), (cx, y - 26), stroke: .5pt + c.hair) }
    content((cx + 4, y - 7), small(label, size: 5.5pt), anchor: "west")
    content((cx + 4, y - 18), text(size: 7pt, fill: c.ink, value), anchor: "west")
  }
  line((x0, y - 26), (x1, y - 26), stroke: .5pt + c.hair)
  y -= 34

  // Series box.
  rect((x0, y), (x1, y - 30), stroke: .5pt + c.hair, name: "wf-series")
  rect((x0, y), (x1, y - 12), fill: c.ink, stroke: none)
  content((x0 + 5, y - 6), small("Series / Theme Tour", fill: white, size: 6pt), anchor: "west")
  content((x1 - 5, y - 6), small("Part 2 of 3", fill: c.orange2, size: 6pt), anchor: "east")
  content((x0 + 5, y - 21), txt(size: 6.5pt, fill: c.ink)[← Part one · All parts], anchor: "west")
  y -= 38

  // Table of contents.
  rect((x0, y), (x1, y - 36), stroke: .5pt + c.hair, name: "wf-toc")
  line((x0, y), (x1, y), stroke: 1.2pt + c.ink)
  content((x0 + 6, y - 8), small("Contents", fill: c.orange, size: 6pt), anchor: "west")
  content((x0 + 6, y - 19), text(size: 6.5pt, fill: c.ink)[#text(fill: c.orange)[01] First section], anchor: "west")
  content((x0 + 6, y - 29), text(size: 6.5pt, fill: c.ink)[#text(fill: c.orange)[02] Second section], anchor: "west")
  y -= 46

  // Prose.
  for (i, f) in (1, .92, .97, .55).enumerate() {
    rect((x0, y - i * 8), (x0 + w * f, y - i * 8 - 3.5), fill: c.grey1, stroke: none)
  }
  y -= 40

  if footer {
    rect((x0, y), (x1, y - 20), stroke: (paint: c.grey2, thickness: .6pt, dash: "dashed"), radius: 2, name: "wf-extra")
    content((x0 + 6, y - 10), txt(size: 6.5pt)[comments, a newsletter form …], anchor: "west")
    y -= 30
    line((x0, y), (x1, y), stroke: .5pt + c.hair)
    rect((x0, y), (x1, y - 14), stroke: none, name: "wf-footer")
    content((x0, y - 8), small("GitHub · Email · RSS"), anchor: "west")
    y -= 14
  }

  // The sheet behind it all, drawn last but placed underneath.
  on-layer(-1, rect((x0 - pad, y0 + pad), (x1 + pad, y - pad), fill: white, stroke: .6pt + c.hair, radius: 3))
}

/// A file, folder or setting: a box `w` wide whose top-left is (x, y), with
/// a monospace label and an optional note under it.
#let entry(x, y, w, label, note: none, tone: "plain", name: none, h: auto) = {
  import cetz.draw: *
  let h = if h != auto { h } else if note == none { 20 } else { 30 }
  let (fill, stroke) = (
    plain: (white, .6pt + c.hair),
    blue: (c.blue1, .6pt + c.blue),
    orange: (c.orange1, .8pt + c.orange),
    teal: (c.teal1, .6pt + c.teal),
    dark: (c.ink, .6pt + c.ink),
    ghost: (white, (paint: c.grey2, thickness: .6pt, dash: "dashed")),
  ).at(tone)
  let ink = if tone == "dark" { white } else { c.ink }
  rect((x, y), (x + w, y - h), fill: fill, stroke: stroke, radius: 3, name: name)
  let top = if note == none { y - h / 2 } else { y - 9 }
  content((x + 7, top), anchor: "west", text(size: 8pt, weight: 600, fill: ink, label))
  if note != none {
    content((x + 7, y - h + 8), anchor: "west", txt(size: 7pt, fill: if tone == "dark" { c.hair } else { c.muted }, note))
  }
}

/// A group panel with an uppercase title above its top-left corner.
#let panel(x0, y0, x1, y1, title, bg: c.panel, title-fill: c.orange) = {
  import cetz.draw: *
  rect((x0, y0), (x1, y1), fill: bg, stroke: .5pt + c.hair, radius: 4)
  content((x0, y0 + 4), tag(fill: title-fill, title), anchor: "south-west")
}

// ============================================================================
// Home: what a build makes
// ============================================================================

#let fig-overview() = figure-canvas({
  import cetz.draw: *
  let (lx, lw) = (0, 150)
  let (rx, rw) = (362, 182)
  let gap = 36

  // Your files.
  let mine = (
    ("tola.toml", "settings and theme options", "plain"),
    ("content/**/*.typ", "posts and pages", "plain"),
    ("assets/", "your images and files", "plain"),
    ("site.typ", "optional: Typst-valued settings", "ghost"),
  )
  panel(lx - 8, 8, lx + lw + 8, -(mine.len() * gap) + 2, "your site")
  for (i, (label, note, tone)) in mine.enumerate() {
    entry(lx, -i * gap, lw, raw(label), note: note, tone: tone)
  }

  // The build, and the theme it pulls in.
  let mx = 196
  entry(mx, -38, 120, [tola build], note: [or tola dev / preview], tone: "dark", name: "build")
  entry(mx, -104, 120, [nasapunk module], note: [theme/ or Git · tola.lock], tone: "orange", name: "theme")
  arrow("theme.north", "build.south", color: c.orange, w: 1pt)
  content((mx + 60, -150), align(center, txt(size: 7pt)[`tola update nasapunk`\ replaces only this]), anchor: "north")

  // What comes out.
  let out = (
    ("posts/<name>/", "one page per post"),
    ("index · archive · tags · series", "listings and pages"),
    ("feed.xml · sitemap.xml", "with [site] origin"),
    ("pagefind/", "full-text search index"),
    ("llms.txt · index.typ.txt", "for AI agents"),
    ("social.png", "link preview cards"),
  )
  let og = 32
  panel(rx - 8, 8, rx + rw + 8, -(out.len() * og) + 2, "public/", title-fill: c.blue)
  for (i, (label, note)) in out.enumerate() {
    entry(rx, -i * og, rw, raw(label), note: note, h: 26)
  }

  // Flow: your files -> build -> public/.
  arrow((lx + lw + 8, -53), "build.west", color: c.ink, w: 1pt)
  arrow("build.east", (rx - 8, -53), color: c.ink, w: 1pt)
})

// ============================================================================
// Configuration: which option changes which part of a page
// ============================================================================

#let fig-site-options() = figure-canvas({
  import cetz.draw: *
  let (x0, w) = (178, 204)
  let (lx, rx) = (x0 - 26, x0 + w + 26)
  post-page(x0, 0, w)

  /// Label `key` beside part `part`, on the left or right, with a leader.
  let mark(part, key, note, side: "left", dy: 0) = {
    let edge = if side == "left" { part + ".west" } else { part + ".east" }
    let at = ((edge, "-|", (if side == "left" { lx } else { rx }, 0)))
    let lbl = (rel: (0, dy), to: at)
    content(lbl, callout-label(key, note, side: if side == "left" { right } else { left }),
      anchor: if side == "left" { "east" } else { "west" })
    let gap = if side == "left" { (rel: (4, 0), to: lbl) } else { (rel: (-4, 0), to: lbl) }
    line(gap, (rel: (if side == "left" { -3 } else { 3 }, 0), to: edge), stroke: .5pt + c.line)
    circle(edge, radius: 1.4, fill: c.orange, stroke: none)
  }

  mark("wf-brand", raw("[site] title"), [header and tab title])
  mark("wf-doc", raw("doc-prefix"), [TN → TN-007])
  mark("wf-toc", raw("toc-depth"), [levels numbered and listed])
  mark("wf-nav", raw("nav"), [header links], side: "right", dy: 6)
  mark("wf-author", raw("[site] authors"), [byline, citation], side: "right", dy: -4)
  mark("wf-extra", raw("post-footer-extra"), [comments · site.typ], side: "right")
  mark("wf-footer", raw("social-links"), [footer links], side: "right", dy: -6)

  // mission: above the page, pointing down at the code by the title.
  content((rel: (0, 30), to: "wf-mission.north"), callout-label(raw("mission"), [orange code by the title], side: center), anchor: "south")
  line((rel: (0, 27), to: "wf-mission.north"), (rel: (0, 2), to: "wf-mission.north"), stroke: .5pt + c.line)
  circle("wf-mission.north", radius: 1.4, fill: c.orange, stroke: none)

  // content-width: the text column, measured under the page.
  let yb = -322
  line((x0, yb), (x0 + w, yb), stroke: .6pt + c.blue, mark: (start: "|", end: "|", scale: .6))
  content((x0 + w / 2, yb - 6), callout-label(raw("content-width"), [width of the text column, in px], side: center), anchor: "north")
})

// ============================================================================
// Writing Posts: where each tola-meta field shows
// ============================================================================

#let fig-post-anatomy() = figure-canvas({
  import cetz.draw: *
  let (x0, w) = (300, 248)
  post-page(x0, 0, w, header: false, footer: false)

  /// A numbered marker tying a field to the part of the page it fills.
  let badge(p, n, hot: false) = {
    circle(p, radius: 5.5, fill: if hot { c.orange } else { c.blue }, stroke: none)
    content(p, text(size: 6.5pt, weight: 700, fill: white, str(n)))
  }

  // The source, one numbered line per field, and where each number lands.
  let fields = (
    ("title", "\"Cache Coherence Notes\"", (rel: (-22, 0), to: "wf-title.west")),
    ("summary", "\"One line for lists …\"", (rel: (-22, 0), to: "wf-summary.west")),
    ("tags", "(\"systems\", \"notes\")", (rel: (-22, 0), to: "wf-tags.west")),
    ("date", "\"2026-10-18\"", (rel: (-8, -7), to: "wf-date.north-east")),
    ("updated", "\"2026-11-02\"", (rel: (-8, -7), to: "wf-revised.north-east")),
    ("series", "\"Theme Tour\"", (rel: (-22, 0), to: "wf-series.west")),
    ("part", "2", (rel: (-62, -6), to: "wf-series.north-east")),
    ("toc-depth", "2", (rel: (-22, 0), to: "wf-toc.west")),
  )
  let (sx, sy, lh) = (10, -16, 16)
  let src(body) = text(size: 7.5pt, fill: c.ink, body)
  rect((0, sy + 20), (222, sy - fields.len() * lh - 16), fill: c.panel, stroke: .5pt + c.hair, radius: 3)
  content((0, sy + 24), tag[content/posts/cache.typ], anchor: "south-west")
  content((sx, sy + 6), src(raw("#tola-meta((")), anchor: "west")
  for (i, (key, value, at)) in fields.enumerate() {
    let y = sy - (i + .6) * lh
    badge((sx + 6, y), i + 1, hot: i == 0)
    content((sx + 18, y), src[#text(fill: c.blue, weight: 600, raw(key + ":")) #raw(value + ",")], anchor: "west")
    badge(at, i + 1, hot: i == 0)
  }
  content((sx, sy - fields.len() * lh - 6), src(raw("))")), anchor: "west")

  // Fields that change something other than this page.
  let others = (
    (raw("weight"), [order on the home page]),
    (raw("image"), [preview image when shared]),
    (raw("draft"), [not published at all]),
  )
  let oy = sy - fields.len() * lh - 44
  content((0, oy + 4), tag(fill: c.muted)[not on the page], anchor: "south-west")
  for (i, (k, note)) in others.enumerate() {
    content((0, oy - 8 - i * 13), [#text(size: 8pt, weight: 600, fill: c.blue, k) #h(4pt) #txt(size: 7pt, note)], anchor: "west")
  }
})

// ============================================================================
// Keyboard Shortcuts: one palette, four lists
// ============================================================================

#let fig-palette() = figure-canvas({
  import cetz.draw: *
  let key(body) = box(fill: c.grey1, stroke: .5pt + c.grey2, radius: 2pt, inset: (x: 3.5pt, y: 2.5pt), text(size: 7.5pt, weight: 600, fill: c.ink, body))

  // The four ways in.
  let modes = (
    ([⌘K], none, [search the posts], false),
    ([⌘⇧P], ">", [commands], true),
    ([⌘⇧O], "@", [sections and figures], false),
    ([?], "?", [the keys themselves], false),
  )
  content((0, 14), tag[open with · or type], anchor: "south-west")
  for (i, (k, prefix, what, hot)) in modes.enumerate() {
    let y = -i * 30
    content((0, y), key(k), anchor: "west")
    content((48, y), if prefix == none { txt(size: 7.5pt)[(nothing)] } else {
      box(fill: if hot { c.orange1 } else { white }, stroke: .6pt + if hot { c.orange } else { c.hair }, radius: 2pt, inset: (x: 4pt, y: 2.5pt),
        text(size: 8pt, weight: 700, fill: if hot { c.orange } else { c.ink }, prefix))
    }, anchor: "west", name: "mode-" + str(i))
    content((100, y), txt(size: 7.5pt, fill: if hot { c.ink } else { c.muted }, what), anchor: "west")
  }

  // The palette in ">" mode, filtered by "copy".
  let (dx, dy, dw) = (210, 18, 350)
  let rows = (
    ("Copy link to this page", false),
    ("Copy Typst source of this page", true),
    ("Copy link to Typst source", false),
    ("Copy citation", false),
    ("Copy citation as BibTeX", false),
  )
  let rh = 19
  let bottom = dy - 26 - rows.len() * rh - 18
  rect((dx, dy), (dx + dw, bottom), fill: white, stroke: 1pt + c.ink, radius: 3, name: "dialog")
  // Input row.
  content((dx + 8, dy - 12), small("Command", fill: c.orange), anchor: "west", name: "prompt")
  line((dx + 58, dy - 5), (dx + 58, dy - 19), stroke: .5pt + c.hair)
  content((dx + 66, dy - 12), text(size: 8.5pt, fill: c.ink)[> copy#text(fill: c.orange)[▏]], anchor: "west")
  line((dx, dy - 24), (dx + dw, dy - 24), stroke: .5pt + c.hair)
  for (i, (title, hot)) in rows.enumerate() {
    let y = dy - 26 - i * rh
    if hot { rect((dx + 1, y), (dx + dw - 1, y - rh), fill: c.orange1, stroke: none) ; line((dx + 1, y), (dx + 1, y - rh), stroke: 2pt + c.orange) }
    content((dx + 10, y - rh / 2), text(size: 8pt, fill: c.ink, weight: if hot { 600 } else { 400 }, title), anchor: "west")
    content((dx + dw - 8, y - rh / 2), small("Share"), anchor: "east")
  }
  content((dx + 8, bottom + 9), small("↑↓ select / ↵ run / esc close", size: 6pt), anchor: "west")

  arrow((150, -30), (dx - 3, -30), color: c.orange, w: .9pt)
})

// ============================================================================
// Deployment: GitHub Pages
// ============================================================================

#let fig-deploy() = figure-canvas({
  import cetz.draw: *
  // One-time set-up, the gate the workflow checks.
  entry(0, 0, 150, raw("git push"), note: [to main], tone: "dark", name: "push")
  content((0, -64), tag(fill: c.muted)[once, in the repository], anchor: "south-west")
  entry(0, -68, 150, [Pages source], note: [Settings → Pages → GitHub Actions], h: 32)
  entry(0, -108, 150, raw("DEPLOY_PAGES = true"), note: [Actions variable], h: 32, name: "gate")

  // The workflow.
  let (wx, ww, sh) = (200, 170, 34)
  let steps = (
    (raw("install-tola"), [latest release, checksums checked], "plain"),
    (raw("configure-pages"), [the site's origin and base path], "plain"),
    (raw("tola build"), raw("--origin … --base-path …"), "orange"),
    (raw("upload public/"), [the built site], "plain"),
    (raw("deploy-pages"), [publish], "plain"),
  )
  panel(wx - 8, 8, wx + ww + 8, -(steps.len() * sh) + 2, ".github/workflows/deploy.yml", title-fill: c.blue)
  for (i, (label, note, tone)) in steps.enumerate() {
    entry(wx, -i * sh, ww, label, note: note, tone: tone, h: 28, name: "step-" + str(i))
    if i > 0 { arrow((rel: (0, 0), to: "step-" + str(i - 1) + ".south"), "step-" + str(i) + ".north") }
  }
  arrow("push.east", (wx - 8, -15), color: c.ink, w: 1pt)
  line("gate.east", (wx - 8, -124), stroke: (paint: c.grey2, thickness: .6pt, dash: "dashed"))
  content((174, -121), txt(size: 6.5pt)[runs if], anchor: "south")

  // Where it lands: the same file for both kinds of Pages site.
  let ox = 420
  content((ox, 14), tag[the site], anchor: "south-west")
  entry(ox, -40, 140, raw("you.github.io/"), note: [user site · base path /], h: 32, name: "user")
  entry(ox, -90, 140, raw("you.github.io/blog/"), note: [project site · /blog/], h: 32, name: "proj")
  arrow("step-4.east", (rel: (-3, 0), to: "user.west"))
  arrow("step-4.east", (rel: (-3, 0), to: "proj.west"))
})

// ============================================================================
// Configuration: files for agents
// ============================================================================

#let fig-agents() = figure-canvas({
  import cetz.draw: *
  entry(0, -52, 96, [AI agent], note: [reads the site], tone: "dark", name: "agent")

  let x = 170
  entry(x, 0, 170, raw("/llms.txt"), note: [every post: title, summary, link], tone: "blue", name: "llms")
  entry(x, -60, 170, raw("/posts/x/"), note: [HTML: math and figures as SVG], name: "html")
  entry(x, -128, 210, raw("/posts/x/index.typ.txt"), note: [the Typst source, as written], tone: "orange", name: "src")

  arrow("agent.east", (rel: (-3, 0), to: "llms.west"), color: c.ink, w: .9pt)
  content((133, -8), txt(size: 6.5pt)[1 · index], anchor: "south")
  arrow("agent.east", (rel: (-3, 0), to: "html.west"), color: c.grey2, dash: "dashed")
  content((128, -78), txt(size: 6.5pt)[or a page], anchor: "north")

  // Both lead to the source.
  arrow("llms.east", (410, -15), (410, -143), (rel: (3, 0), to: "src.east"), color: c.orange, w: 1pt)
  content((414, -70), txt(size: 6.5pt, fill: c.orange)[2 · links to\ each source], anchor: "west")
  arrow("html.south", (rel: (0, 3), to: ("src.north-west", "-|", "html.south")), color: c.line)
  content((258, -108), txt(size: 6.5pt)[`<link rel="alternate">`], anchor: "west")

  // Lossy route, said plainly.
  content((0, -150), align(left, txt(size: 6.5pt)[Text extraction drops SVG:\ formulas and figures vanish\ from the HTML route.]), anchor: "north-west")
})

// ============================================================================
// Configuration: the theme's colours
// ============================================================================

/// Day and night values, copied from theme/templates/colors.typ. Fixed
/// colours, so the swatches show both values in either render.
#let theme-colors = (
  ("paper", "#ffffff", "#15191b", "page"),
  ("ink", "#222a2d", "#dde2dc", "text"),
  ("muted", "#65716f", "#919c99", "secondary text"),
  ("orange", "#cb4b22", "#ec6e42", "accent, links"),
  ("blue", "#286379", "#7db4c8", "tags, code names"),
  ("emphasis", "#b44020", "#f2875b", "strong text"),
  ("success", "#35665b", "#79b8a8", "success callout"),
  ("warning", "#8a5b13", "#d9a24c", "warning callout"),
  ("danger", "#a73434", "#e57373", "danger callout"),
  ("hairline", "#b7c5c5", "#3f4b4d", "thin borders"),
  ("panel", "#e6e7dd", "#20282b", "panels"),
  ("code-bg", "#f0f3f2", "#232b2e", "inline code"),
)

#let fig-colors() = figure-canvas({
  import cetz.draw: *
  let (cols, cw, ch, sw) = (3, 186, 34, 44)
  for (i, (name, day, night, use)) in theme-colors.enumerate() {
    let x = calc.rem(i, cols) * cw
    let y = -calc.floor(i / cols) * (ch + 8)
    rect((x, y), (x + sw / 2, y - ch), fill: rgb(day), stroke: none)
    rect((x + sw / 2, y), (x + sw, y - ch), fill: rgb(night), stroke: none)
    rect((x, y), (x + sw, y - ch), stroke: .5pt + c.hair)
    content((x + sw + 7, y - 7), text(size: 8pt, weight: 600, fill: c.ink, raw(name)), anchor: "west")
    content((x + sw + 7, y - 18), txt(size: 6.5pt, day + " · " + night), anchor: "west")
    content((x + sw + 7, y - 28), txt(size: 6.5pt, use), anchor: "west")
  }
  let yl = -4 * (ch + 8) + 2
  content((0, yl), txt(size: 7pt)[each swatch: day | night · set either with the `colors` option], anchor: "north-west")
})
