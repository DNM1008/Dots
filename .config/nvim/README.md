# Neovim config (`zalmt`)

Full reference for every keybind and feature in this config. `KEYMAPS.md`
is the short printable cheat sheet; this file is the complete one.

Leader: `<Space>` · Local leader: `\` · which-key popup after 500 ms.

- [Layout](#layout)
- [Editor behaviour](#editor-behaviour)
- [Keybinds](#keybinds)
- [Features by area](#features-by-area)
- [External dependencies](#external-dependencies)

---

## Layout

```
init.lua                 → require core, then lazy
lua/zalmt/
  core/      options, keymaps, highlights, autocmds, pdf viewer
  utils/     nvim-tree helpers (window picker, drag, play), video player
  plugins/   lsp/ ui/ editor/ completion/ tools/  (one spec per file)
after/queries/ecma/textobjects.scm   JS/TS object-property text objects
```

Plugins are managed by lazy.nvim (bootstrapped on first start). Update
checker runs silently; pending updates show in the statusline.

## Editor behaviour

| Area | Behaviour |
|------|-----------|
| Numbers | Relative + absolute on cursor line, cursor line highlighted |
| Indent | 2 spaces, `expandtab`, `autoindent` |
| Wrapping | Soft wrap with `↪` marker, `linebreak`, `breakindent`; `textwidth=80`, guide at column 80 |
| Search | `ignorecase` + `smartcase` |
| Clipboard | System clipboard is the default register (`unnamedplus`) |
| Splits | Horizontal splits open below, vertical splits open **left** |
| Saving | `autowrite` / `autowriteall`: buffers are written when hidden or switched away from; no swapfiles |
| Reloading | `autoread` + `checktime` on focus, buffer enter and cursor hold — files changed outside nvim (e.g. by Claude) reload automatically |
| Shell | `/bin/zsh -lc` (login shell, so terminals inherit the venv/env) |
| UI | `cmdheight=0`, Catppuccin Macchiato with transparent background and floats, parameters italic |
| Big files | Snacks `bigfile` above 50 MB; treesitter highlighting skipped above 100 KB |
| Timing | `updatetime=250` (diagnostic float on hover), `timeoutlen=500` |

---

## Keybinds

Mode legend: **n** normal, **v** visual, **x** visual (select), **o**
operator-pending, **t** terminal, **i** insert.

### Splits — `<leader>s`

| Key | Mode | Action |
|-----|------|--------|
| `<leader>sv` | n | Vertical split (opens the dashboard in it) |
| `<leader>sh` | n | Horizontal split (opens the dashboard in it) |
| `<leader>se` | n | Equalise split sizes |
| `<leader>sx` | n | Close split |
| `<leader>sm` | n | Maximise / restore split (vim-maximizer) |
| `<C-h/j/k/l>` | n | Move to split left/down/up/right — crosses into tmux panes |
| `<C-\>` | n | Previous split / tmux pane |
| `<A-h/j/k/l>` | n | Swap current buffer with the split in that direction |
| `<A-Left>` / `<A-Right>` | n, t | Narrower / wider by 2 columns |
| `<A-Up>` / `<A-Down>` | n, t | Taller / shorter by 2 rows |

### Tabs — `<leader>t`

| Key | Action |
|-----|--------|
| `<leader>to` | New tab |
| `<leader>tx` | Close tab |
| `<leader>tn` / `<leader>tp` | Next / previous tab |
| `<leader>tf` | Open current buffer in a new tab |
| `<leader>tl` | List tabs |

### Terminal — `<leader><CR>`

One terminal buffer is reused; reopening moves it rather than starting a new shell.

| Key | Mode | Action |
|-----|------|--------|
| `<leader><CR>h` | n | Terminal at the bottom (20 rows) |
| `<leader><CR>v` | n | Terminal on the right (half the width beside nvim-tree) |
| `<Esc>` | t | Leave terminal mode (not in the Claude terminal, see below) |

### File explorer — `<leader>e` (nvim-tree)

Opens on startup without taking focus. Shows git-ignored files, follows
cwd, width adapts to content, reloads git status on refocus.

| Key | Action |
|-----|--------|
| `<leader>ee` | Toggle explorer |
| `<leader>ef` | Toggle explorer, revealing the current file |
| `<leader>ec` | Collapse all folders |
| `<leader>er` | Refresh |
| `<leader>d` *(in tree)* | Drag marked files (or the file under cursor) into a GUI app via ripdrag |
| `<leader>P` *(in tree)* | Play video under cursor fullscreen (kitty overlay + mpv) |
| `<leader>as` *(in tree)* | Add file to Claude context |
| `g?` *(in tree)* | nvim-tree's built-in help (all default tree keys) |

Opening a file with several windows open shows big floating letters to pick
the target window (`F J D K S L A ; C M R U E I W O Q P`). The buffer
being replaced is saved first. With no editable window, a split is created.

### Find — `<leader>f` (Telescope)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files in cwd |
| `<leader>fh` | Find files in `~` |
| `<leader>fr` | Recent files |
| `<leader>fs` | Live grep in cwd |
| `<leader>fc` | Grep word under cursor |

Inside the picker (insert mode):

| Key | Action |
|-----|--------|
| `<C-j>` / `<C-k>` | Next / previous result |
| `<C-q>` | Send selection to quickfix and open it |

Previews render images (Snacks) and PDFs (built-in viewer).

### Code — `<leader>c` and LSP

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ca` | n, v | Code action |
| `<leader>cr` | n | Rename symbol |
| `<leader>cf` | n, v | Format file / selection (conform) |
| `<leader>cd` | n | Generate docstring (neogen) |
| `<leader>cl` | n | Run linters now |
| `<leader>cx` | n | Toggle a focused diagnostics popup (press again to close and return) |
| `gd` | n | Go to definition (Telescope) |
| `gR` | n | References (Telescope) |
| `K` | n | Hover docs *(nvim default)* |
| `[d` / `]d` | n | Previous / next diagnostic *(nvim default)* |
| `gc{motion}` / `gcc` | n, v | Toggle comment *(nvim built-in)* |

### Diagnostics — `<leader>x` (Trouble)

| Key | Action |
|-----|--------|
| `<leader>xw` | Workspace diagnostics |
| `<leader>xd` | Current-buffer diagnostics |
| `<leader>xq` | Quickfix list |
| `<leader>xl` | Location list |
| `<leader>xt` | TODO/FIXME/etc. comments (todo-comments) |

### Completion (insert mode, nvim-cmp)

| Key | Action |
|-----|--------|
| `<C-Space>` | Open completion menu |
| `<C-j>` / `<C-k>` | Next / previous item |
| `<C-f>` / `<C-b>` | Scroll docs down / up |
| `<CR>` | Confirm (only an explicitly selected item) |
| `<C-e>` | Close menu |

Sources: LSP, LuaSnip (+ friendly-snippets), buffer words, paths, Neorg.
Confirming a function inserts its `()` (autopairs).

### Text objects and motions (treesitter)

Use `a` (outer) or `i` (inner) + suffix in visual or operator mode — e.g.
`daf`, `yim`, `vic`, `ci=`. Selection looks ahead to the next match.

| Suffix | Object |
|--------|--------|
| `=` | Assignment — `l=` / `r=` left / right side |
| `:` | Object property, JS/TS — `l:` / `r:` key / value |
| `a` | Parameter / argument |
| `i` | Conditional |
| `l` | Loop |
| `f` | Function call |
| `m` | Method / function definition |
| `c` | Class |

Jumps (normal, visual, operator; added to the jumplist):

| Start next/prev | End next/prev | Target |
|-----------------|---------------|--------|
| `]f` `[f` | `]F` `[F` | Function call |
| `]m` `[m` | `]M` `[M` | Method / function definition |
| `]k` `[k` | `]K` `[K` | Class |
| `]i` `[i` | `]I` `[I` | Conditional |
| `]o` `[o` | `]O` `[O` | Loop |
| `]x` | | Next scope |
| `]z` | | Next fold |

`;` / `,` repeat the last treesitter jump **or** `f`/`F`/`t`/`T` forward /
backward. Built-in `]c`, `]l`, `]s` are untouched.

### Swap — `<leader>m`

| Key | Action |
|-----|--------|
| `<leader>ma` / `<leader>mA` | Swap argument with next / previous |
| `<leader>mp` / `<leader>mP` | Swap object property with next / previous |
| `<leader>mf` / `<leader>mF` | Swap function with next / previous |

### Editing operators

| Key | Mode | Action |
|-----|------|--------|
| `s{motion}` | n | Replace motion with the yanked text (substitute.nvim) |
| `ss` | n | Replace line with the yanked text |
| `S` | n | Replace to end of line with the yanked text |
| `s` | x | Replace selection with the yanked text |
| `ys{motion}{char}` | n | Add surround (nvim-surround) — `yss` whole line |
| `cs{old}{new}` | n | Change surround |
| `ds{char}` | n | Delete surround |
| `S{char}` | v | Surround selection |
| `w` `b` `e` `ge` `iw` `aw` | n, o, x | Word motions stop at camelCase humps and treat `_` as a space (wordmotion) |
| `j` / `k` | n | Move by screen line; with a count (`5j`) by real line |
| `<Esc>` | n | Clear search highlight |

Brackets/quotes auto-close (treesitter-aware); HTML/JSX tags auto-close and
auto-rename.

### Claude Code — `<leader>a`

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ac` | n | Toggle Claude terminal |
| `<leader>an` | n | New chat (ends the running one, remembered for `<leader>ap`) |
| `<leader>ap` | n | Swap back to the previous chat |
| `<leader>aq` / `<leader>ZZ` | n | Close the chat |
| `<leader>aC` | n | Continue last session |
| `<leader>ar` | n | Resume — pick a session |
| `<leader>af` | n | Focus Claude |
| `<leader>am` | n | Select model |
| `<leader>ab` | n | Add current buffer to context |
| `<leader>as` | v | Send selection |
| `<leader>aa` / `<leader>ad` | n | Accept / deny proposed diff |

Inside the Claude terminal:

| Key | Mode | Action |
|-----|------|--------|
| `<Esc>` | t | Sent to Claude (interrupts it) |
| `<Esc><Esc>` | t | Leave terminal mode (normal mode; `y` copies to system clipboard) |
| `ZZ` | n | Close the chat |
| `p` | n | Paste clipboard into Claude and re-enter terminal mode |

Claude starts with `COLORTERM=truecolor`: nvim's `:terminal` drops it, and
without it Claude falls back to 256 colours.

### Git — `<leader>g`

| Key | Action |
|-----|--------|
| `<leader>gg` | LazyGit in a float (Snacks) |

### Lazy / Mason — `<leader>l`

| Key | Action |
|-----|--------|
| `<leader>lz` | Open Lazy |
| `<leader>ls` / `<leader>lu` / `<leader>lx` | Lazy sync / update / clean |
| `<leader>lm` | Open Mason |

### Messages — `<leader>n` (Noice)

| Key | Action |
|-----|--------|
| `<leader>nl` | Last message |
| `<leader>nh` | Message history (split) |

### Notes — `<leader>o` (Neorg)

| Key | Action |
|-----|--------|
| `<leader>oo` | Open notes index (`~/notes`) |
| `<leader>or` | Close notes, return to previous buffers |
| `<leader>oj` | Today's journal entry |

In `.norg` buffers Neorg's own keys sit under `\` (which-key labels them):
`\t` todo states, `\l` lists, `\i` insert (e.g. date), `\n` new note,
`\c` magnify code block; `<C-Space>` cycles a task, `<CR>` follows a link.

### Markdown — `<leader>p`

| Key | Action |
|-----|--------|
| `<leader>pt` | Live preview (vellum) |
| `<leader>pz` | Zoom diagram / image under cursor (vellum) |
| `<leader>pp` | Render `foo.md` → `foo.pdf` next to it with pandoc (`--defaults pdf`, resources resolved from the file's dir) |

The preview opens in a split beside the source. Markdown files are not
rendered in-buffer; render-markdown is kept only for notebook Markdown
cells (nvjup). Images and LaTeX still render inline via Snacks.

### CSV — `<leader>v`

| Key | Mode | Action |
|-----|------|--------|
| `<leader>vc` | n | Toggle aligned table view (CSV buffers only) |
| `<Tab>` / `<S-Tab>` | n, v | Next / previous field end |
| `<Enter>` / `<S-Enter>` | n, v | Next / previous row |
| `if` / `af` | o, x | Inner / outer field (overrides the treesitter call object in CSV) |

Lines starting with `#` or `//` are treated as comments.

### Zen — `<leader>z`

| Key | Action |
|-----|--------|
| `<leader>zz` | Zen mode: centred 60 % window, dimmed surroundings, no numbers/signs/statusline |

### PDF viewer (opening any `.pdf`)

| Key | Action |
|-----|--------|
| `J` / `<PageDown>` | Next page |
| `K` / `<PageUp>` | Previous page |
| `gg` / `G` | First / last page |
| `gz` | Open in zathura |

### Video player (opening `.mp4 .mkv .webm .mov .avi .m4v`)

| Key | Action |
|-----|--------|
| `p` | Play / pause (restarts after stop or end) |
| `q` | Stop |
| `h` / `l` | Seek −5 s / +5 s |
| `m` | Mute |

### Dashboard (nvim started with no files)

| Key | Action |
|-----|--------|
| `e` | New file (prompts for a name) |
| `SPC ee` | Toggle explorer |
| `SPC ff` | Find file |
| `SPC fs` | Find word |
| `q` | Quit |

---

## Features by area

### LSP, formatting, linting

- **Servers** (auto-installed via mason-lspconfig): `pyright`, `lua_ls`
  (knows the `vim` global, lazydev for nvim API), `clangd`, `ts_ls`. All
  get nvim-cmp capabilities. File renames in nvim-tree update imports
  (nvim-lsp-file-operations).
- **Mason tools** installed automatically once Mason loads (first file
  opened): prettierd, prettier,
  eslint_d, typescript-language-server, htmlhint, stylua,
  lua-language-server, pyright, ruff, shfmt, shellcheck, markdownlint-cli2,
  clangd.
- **Format on save** (conform, LSP fallback, 3 s timeout):

  | Filetypes | Formatter |
  |-----------|-----------|
  | js, ts, jsx, tsx, svelte, css, html, json, yaml, markdown, graphql, liquid | prettierd → prettier |
  | lua | stylua |
  | python | ruff format |
  | sh, bash | shfmt |
  | go | gofmt |
  | rust | rustfmt |
  | c, cpp | clang-format |

- **Linting** on buffer enter, save and leaving insert mode (nvim-lint):
  shellcheck (sh/bash), htmlhint, eslint_d (js/ts/jsx/tsx/svelte),
  markdownlint-cli2. Ruff uses `~/.config/ruff/pyproject.toml`.
- **Diagnostics**: virtual text, underline, severity-sorted, icons in the
  sign column, not updated in insert mode; a float opens automatically when
  the cursor rests on a diagnostic.

### Treesitter

Parsers ensured: bash, comment, css, gitignore, html, javascript, json,
lua, markdown, markdown_inline, prisma, python, query, svelte, tsx,
typescript, vim, vimdoc, yaml. Any other filetype with a known parser
installs it on first open. Highlighting is skipped for files over 100 KB.

### Notes, notebooks, documents

- **Neorg**: workspace `notes` at `~/notes`, concealer, cmp completion,
  journal. The `norg` / `norg_meta` parsers are compiled straight into
  `site/parser` (luarocks and nvim-treesitter can't build them here).
- **Jupyter** (nvjup): opening `.ipynb` gives a notebook editor; rich
  output shown through awrit (electron, built by lazy on install).
- **Word** (nvim-docx): `.docx .docm .dotx .dotm .doc .dot` open as
  Markdown; `:w` writes Word back, unchanged blocks byte for byte (`.doc`
  saves a `.docx` alongside). `:DocxPreview` live browser preview,
  `:DocxInfo`, `:DocxExportMarkdown`, `:DocxFromMarkdown`. Pure Lua, no
  pandoc. `after/plugin/docx-zip.lua` keeps Neovim 0.13's zip plugin off
  Word files (nvim-docx only detaches the old one).
- **PDF**: pages rasterised with `pdftoppm` at 150 dpi, cached in
  `stdpath("cache")/pdfview`, shown with Snacks image; statusline shows
  `file — page N/M`. Fast page presses are debounced.
- **Images**: png, jpg, gif, bmp, webp, tiff, heic, avif, icns open as
  images (Snacks, kitty graphics).
- **Video**: plays inside the window via mpv's kitty output relayed through
  nvim. Starts when shown, stops when hidden, pauses while on another tab,
  follows resizes/moves (relaunching at higher resolution when enlarged).

### UI

- Catppuccin Macchiato, transparent; Lualine with mode colours, a red
  `REC @x` indicator while recording a macro, and Lazy update count.
- Noice: cmdline as a centred popup, messages in the mini view, long
  messages to a split; nvim-notify with fade.
- Indent guides (`┊`), hex/named/Tailwind colours shown as backgrounds,
  references to the word under cursor highlighted (Snacks words), smooth
  scrolling, Snacks input/select popups.

### Startup

- Dashboard (alpha) when started without files.
- nvim-tree opens on the left, focus stays on the editor window.
- Perl/Node/Ruby providers disabled.

---

## External dependencies

| Tool | Used by |
|------|---------|
| kitty (with `listen_on` for `<leader>P`) | Images, PDF, video |
| mpv | Video player, `<leader>P` |
| poppler (`pdftoppm`, `pdfinfo`) | PDF viewer |
| zathura | `gz` in PDF viewer |
| pandoc (+ a `pdf` defaults file) | `<leader>pp` |
| ripdrag | `<leader>d` in nvim-tree |
| lazygit | `<leader>gg` |
| ripgrep, make, C/C++ compiler | Telescope grep, fzf-native, treesitter/Neorg parsers |
| tmux (optional) | `<C-h/j/k/l>` across panes |
| uv, bun | nvjup / awrit builds |
| `claude` CLI | Claude Code integration |
