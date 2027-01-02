# garden

Jackson's personal digital garden: short posts/notes, built as a static site
with [Pollen](https://docs.racket-lang.org/pollen/) (Racket) and deployed to
Cloudflare Pages.

## Layout

- `src/` — the actual Pollen project root. Everything lives here:
  - `*.html.pm` — page sources, one per post. `#lang pollen`.
  - `pollen.rkt` — project-wide `root` decoder and `setup` (command char, etc).
  - `template.html` — shared HTML shell. Excluded from published output by
    `omitted-path?` in `pollen.rkt`, not by `.gitignore`.
  - `style.css`, `fonts/` — static assets, copied through as-is.
  - `*.html` (compiled output) and `compiled/` (Pollen's cache) are
    gitignored — never hand-edit a `.html` file, edit the matching `.html.pm`.
- `dist/` — publish target (gitignored). Produced by `raco pollen publish`,
  deployed via Wrangler. Not a build input.

## Writing a post

Add `src/<slug>.html.pm`:

```
#lang pollen

~h1{Title}

A paragraph. Wrap lines however you like for readability while editing —
single newlines are plain whitespace and have no effect on the rendered
output.

A blank line starts a new paragraph (<p>). Use ~br{} if you want an actual
visible line break inside a paragraph.
```

The command character is `~` (not Pollen's default lozenge) — see
`command-char` in `pollen.rkt`.

`index.html.pm` lists every other page automatically via `(page-list)`
(defined in `pollen.rkt`) — it scans `src/` for `*.html.pm` files, titles
each from its `~h1{}`, and links to them newest-first. A new post just
needs its file created; the homepage doesn't need editing.

## Previewing

```
cd src && raco pollen start
```

The project root for the dev server is wherever you run this from, so it
must be run from `src/`, not the repo root — otherwise every URL needs a
`/src/` prefix and bare paths 404 (misleadingly with HTTP 200, since
Pollen's dev server doesn't set the status code on its error page). Default
port is 8080.

## Publishing

```
raco pollen publish src dist
wrangler pages deploy dist
```

(Cloudflare Pages project: `garden`.)
