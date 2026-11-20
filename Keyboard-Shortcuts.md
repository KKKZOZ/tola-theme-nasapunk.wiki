Every page answers a few shortcuts. Four of them open one palette, a box with a list under it; how the query starts picks the list. On Windows and Linux, hold `Ctrl` in place of `Cmd`.

| Keys | Query starts with | List |
| --- | --- | --- |
| `Cmd + K` | nothing | Search: posts whose text matches, from the same Pagefind index as the search page |
| `Cmd + Shift + P` | `>` | Commands: go to a page of the header, switch theme, back to top, copy a link to the page, copy its Typst source or a link to it (when `publish-sources` is on; see [Configuration](Configuration#files-for-agents)); on a post, the next and previous posts, copy its citation (a line of text, or BibTeX) and print |
| `Cmd + Shift + O` | `@` | Sections: the headings of the page, and its figures and tables that have a caption; on the archive, tag and series pages, the years, tags and series |
| `?` | `?` | Keys: the shortcuts on this page |

The `⌘K` keycap in the header opens the search on a click. It is hidden on touch screens and in windows narrower than 600px.

## Inside the palette

| Key | Does |
| --- | --- |
| `↑` `↓` | Move through the list |
| `Enter` | Open the entry, or run the command |
| `Cmd + Enter` | Open the entry in a new tab |
| `Esc` | Close the palette; so does a click outside it, or the shortcut that opened it |

Commands and sections narrow as you type; letters match in order, not only side by side. Search shows the first eight matches, then an entry that leads to the search page for the rest. On the search page, `Cmd + K` puts the cursor in its box instead.

## Single keys

These work with no palette open and the cursor outside a text box.

| Key | Does |
| --- | --- |
| `j` `k` | Move to the next or previous post of a list (home, archive, tags, series, search results); `Enter` opens it |
| `[` `]` | Go to the previous or next post; on the home page, the previous or next page of the list |
| `?` | List the keys |

## Limits

- Browsers keep some shortcuts for themselves, and a page never sees them (in Firefox, `Cmd + Shift + P` opens a private window). Every list is still reachable: open the palette another way and type `>`, `@` or `?`.
- `tola dev` skips the search index, so the search list reports that it is not built. Commands and sections work as usual.

## Changing it

The palette is `theme/assets/scripts/palette.js`, loaded on every page from `scripts` in `theme/templates/layout.typ`; its styles are the `.palette` rules in `theme/assets/styles/site.css`. With the theme installed as a module, swap in your own copy of the script with `[modules.nasapunk.assets.replace]` (see [Configuration](Configuration#replacing-theme-files)); removing the keycap or the palette means editing the theme, in a local copy.

- **Add a command**: push an entry in `commands()`: `{ title, hint, href }` for a link, or `{ title, hint, run }` for an action.
- **Change the keys**: edit the `keydown` listener at the end of the file, and the `keys()` list the `?` palette shows.
- **Remove the keycap**: delete the `palette-mark` button in `site-header` (`theme/templates/layout.typ`).
- **Remove the palette**: drop `"palette.js"` from `scripts`, and the keycap with it.
