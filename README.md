# 🚀 My Neovim Configuration

## 🛠️ Installation

This config is installed by [nix-dotfiles](https://github.com/herschel21/nix-dotfiles):
its `bootstrap.sh` clones this repo to `~/dotfiles/nvim-configuration`, and Home Manager
links `nvim/` to `~/.config/nvim`. Edits here take effect the next time you start Neovim.

Mason installs `clangd` and `lua_ls` when you first open a C, C++, Lua or Rust file.
`rust-analyzer` comes from Nix.

## ⌨️ Keymaps

The leader key is `<Space>`. `Ctrl+p`, `Ctrl+n`, `Ctrl+s`, `Ctrl+h` and `Ctrl+g` belong to
Zellij, so nothing here depends on them.

### General

| Keymap | Mode | Action |
|--------|------|--------|
| `jk` or `kj` | Insert | Exit insert mode |
| `<leader>ww` | Normal | Save file |
| `<leader>q` | Normal | Quit window |
| `<Esc>` | Normal | Clear search highlights |
| `<leader>z` | Normal | Toggle transparent background |
| `<leader>lw` | Normal | Toggle line wrapping |
| `<leader>do` | Normal | Toggle diagnostics |

### Movement and editing

| Keymap | Mode | Action |
|--------|------|--------|
| `<C-d>` / `<C-u>` | Normal | Scroll half a page and center |
| `n` / `N` | Normal | Next / previous match and center |
| `<C-o>` / `<C-i>` | Normal | Jump back / forward (built in) |
| `x` | Normal | Delete character without copying |
| `<leader>+` / `<leader>-` | Normal | Increment / decrement number |
| `<leader>j` | Normal | Replace word under cursor (repeat with `.`) |
| `<leader>y` / `<leader>Y` | Normal, Visual / Normal | Yank to system clipboard |
| `<` / `>` | Visual | Indent and keep selection |
| `<C-j>` / `<C-k>` | Visual | Move selected lines down / up |
| `p` | Visual | Paste without losing the last yank |
| `<C-Space>` | Normal, Visual | Select syntax node / grow selection |
| `<BS>` | Visual | Shrink selection |
| `af` / `if`, `ac` / `ic` | Visual, Operator | Outer / inner function, class |
| `gcc` / `gc` | Normal / Visual | Toggle line comment |
| `gbc` / `gb` | Normal / Visual | Toggle block comment |

### Windows, buffers and tabs

| Keymap | Mode | Action |
|--------|------|--------|
| `<leader>sv` / `<leader>sx` | Normal | Split vertically / horizontally |
| `<leader>se` / `<leader>sz` | Normal | Equalize splits / close split |
| `<leader>w` | Normal | Go to left split |
| `<C-j>` / `<C-k>` / `<C-l>` | Normal | Go to split below / above / right |
| `<C-Up>` / `<C-Down>` / `<C-Left>` / `<C-Right>` | Normal | Resize split |
| `<S-l>` / `<S-h>` | Normal | Next / previous buffer |
| `<leader>1` to `<leader>9` | Normal | Go to buffer 1-9 |
| `<leader>x` / `<leader>b` | Normal | Close buffer / new buffer |
| `<leader>to` / `<leader>tx` | Normal | Open / close tab |
| `<leader>tn` / `<leader>tp` | Normal | Next / previous tab |

### Files and search

| Keymap | Mode | Action |
|--------|------|--------|
| `<leader>e` / `\` | Normal | Toggle nvim-tree / reveal current file |
| `<leader>f` or `<leader>sf` | Normal | Find files |
| `<leader>sg` / `<leader>sw` | Normal | Grep / search word under cursor |
| `<leader>/` / `<leader>s/` | Normal | Search in buffer / in open files |
| `<leader>sb` / `<leader>sm` | Normal | Buffers / marks |
| `<leader>?` or `<leader>s.` | Normal | Recent files |
| `<leader>sh` / `<leader>sd` | Normal | Help / diagnostics |
| `<leader>sr` / `<leader>sR` | Normal | Resume last search / search and replace |
| `<leader>o` / `<leader>on` | Normal | Code outline / outline navigation |

Inside Telescope: `<C-j>` / `<C-k>` move, `<C-x>` / `<C-v>` open in a split, `<C-t>` opens
in a tab, `<C-a>` sends to the quickfix list.

### LSP

| Keymap | Mode | Action |
|--------|------|--------|
| `gd` / `gD` | Normal | Go to definition / declaration |
| `gr` / `gI` | Normal | References / implementation |
| `<leader>D` | Normal | Type definition |
| `<leader>ds` / `<leader>dw` | Normal | Document / workspace symbols |
| `<leader>de` | Normal | Show diagnostic |
| `[d` / `]d` | Normal | Previous / next diagnostic |
| `<leader>rn` / `<leader>ca` | Normal | Rename / code action |
| `<leader>th` | Normal | Toggle inlay hints |

### Completion

| Keymap | Mode | Action |
|--------|------|--------|
| `<C-j>` / `<C-k>`, `<Tab>` / `<S-Tab>` | Insert | Next / previous item |
| `<CR>` / `<C-Space>` | Insert | Confirm / trigger completion |
| `<C-u>` / `<C-f>` | Insert | Scroll documentation |
| `<C-l>` / `<C-e>` | Insert, Select | Jump forward / back in snippet |

### Git

| Keymap | Mode | Action |
|--------|------|--------|
| `<leader>gs` | Normal | Neogit status |
| `<leader>gc` / `<leader>gp` / `<leader>gl` | Normal | Commit / push / pull |
| `<leader>gb` / `<leader>glg` / `<leader>grf` | Normal | Branch / log / reflog |
| `<leader>gdd` | Normal | Push with the `qnx-dut53` target option |
| `]c` / `[c` | Normal | Next / previous hunk |
| `<leader>hs` / `<leader>hr` / `<leader>hu` | Normal | Stage / reset / undo stage hunk |
| `<leader>hp` / `<leader>hb` / `<leader>hd` | Normal | Preview / blame / diff |
| `<leader>tb` | Normal | Toggle line blame |

### Sessions and documents

| Keymap | Mode | Action |
|--------|------|--------|
| `<leader>wr` / `<leader>ws` / `<leader>wd` | Normal | Search / save / delete session |
| `<leader>wa` | Normal | Toggle session autosave |
| `<leader>mp` | Normal | Markdown preview |
| `<leader>pc` / `<leader>pv` / `<leader>pt` | Normal | PlantUML: compile / view / toggle auto compile |

---

By [herschel21](https://github.com/herschel21)
