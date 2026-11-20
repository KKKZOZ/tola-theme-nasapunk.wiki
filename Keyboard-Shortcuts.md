One palette, four lists: the shortcut you press, or the first character you type, picks the list. On Windows and Linux, `Ctrl` replaces `Cmd`.

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-palette.night.png"><img src="https://raw.githubusercontent.com/wiki/KKKZOZ/tola-theme-nasapunk/images/fig-palette.png" width="747" alt="The four ways into the palette, and the palette in command mode filtered by copy, with Copy Typst source of this page selected"></picture>

| Keys | Query starts with | List |
| --- | --- | --- |
| `Cmd + K` | nothing | Search: posts whose text matches (the search page's Pagefind index) |
| `Cmd + Shift + P` | `>` | Commands: header pages, switch theme, back to top, copy the page's link, copy its [Typst source](Configuration#files-for-agents) or the source's link; on a post also next / previous post, copy citation (text or BibTeX), print |
| `Cmd + Shift + O` | `@` | Sections: headings, captioned figures and tables; on the archive, tag and series pages, years, tags and series |
| `?` | `?` | Keys: the shortcuts on this page |

The `⌘K` keycap in the header opens search on a click (hidden on touch screens and below 600px).

## Inside the palette

| Key | Does |
| --- | --- |
| `↑` `↓` | Move through the list |
| `Enter` | Open the entry, or run the command |
| `Cmd + Enter` | Open the entry in a new tab |
| `Esc` | Close the palette; so does a click outside it, or the shortcut that opened it |

- Commands and sections narrow as you type; letters match in order, not only side by side.
- Search shows eight matches, then an entry leading to the search page for the rest.
- On the search page, `Cmd + K` focuses its own box.

## Single keys

These work with no palette open and the cursor outside a text box.

| Key | Does |
| --- | --- |
| `j` `k` | Move to the next or previous post of a list (home, archive, tags, series, search results); `Enter` opens it |
| `[` `]` | Go to the previous or next post; on the home page, the previous or next page of the list |
| `?` | List the keys |

## Limits

- Browsers keep some shortcuts (Firefox: `Cmd + Shift + P` opens a private window). Open the palette another way and type `>`, `@` or `?`.
- `tola dev` builds no search index, so search says so; commands and sections work.

## Changing it

The palette is `theme/assets/scripts/palette.js` (loaded from `scripts` in `theme/templates/layout.typ`), styled by the `.palette` rules in `site.css`. With the theme as a module, swap in your own copy of the script with [`[modules.nasapunk.assets.replace]`](Configuration#replacing-theme-files); removing the keycap or the palette needs a local copy of the theme.

- **Add a command**: push an entry in `commands()`: `{ title, hint, href }` for a link, or `{ title, hint, run }` for an action.
- **Change the keys**: edit the `keydown` listener at the end of the file, and the `keys()` list the `?` palette shows.
- **Remove the keycap**: delete the `palette-mark` button in `site-header` (`theme/templates/layout.typ`).
- **Remove the palette**: drop `"palette.js"` from `scripts`, and the keycap with it.
