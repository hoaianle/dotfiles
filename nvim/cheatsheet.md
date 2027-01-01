# Neovim Cheatsheet

Leader key: `<Space>`

This file documents the custom mappings in this configuration and the most
useful built-in Vim/Neovim commands.

## Custom key mappings

### Files, search, and navigation

| Key | Action |
| --- | --- |
| `<C-p>` | Find files with fzf |
| `<leader>f` | Search open buffers |
| `<leader>/` | Project search with `rg`; type a pattern and press Enter |
| `<leader>sg` | Project search with `rg`; type a pattern and press Enter |
| `<leader>gf` | Search tracked Git files |
| `<leader>sb` | Search lines in the current buffer |
| `<leader>sl` | Search lines across open buffers |
| `<leader>e` | Toggle NvimTree |
| `h` | In NvimTree: collapse folder or go to parent |
| `l` | In NvimTree: expand folder or open file |

`<leader>/` and `<leader>sg` use `:Rg`, not `:RG`, so ripgrep runs only after
you press Enter. Inside fzf:

| Key | Action |
| --- | --- |
| `<C-t>` | Open selection in a tab split |
| `<C-v>` | Open selection in a vertical split |
| `<C-x>` | Open selection in a horizontal split |

### Buffers

Bufferline calls these “tabs”, but they are actually buffers:

| Key | Action |
| --- | --- |
| `<Tab>` | Next buffer |
| `<S-Tab>` | Previous buffer |
| `<leader>bd` | Close the current buffer |
| `<leader>bD` | Close all file buffers |

When NvimTree is open, closing the last file buffer leaves NvimTree visible
instead of creating an extra editor window.

### Editing and formatting

| Key | Mode | Action |
| --- | --- | --- |
| `<leader>c` | Normal | Toggle comment on the current line |
| `<leader>c` | Visual | Toggle comments on the selection |
| `<leader>lf` | Normal | Format the current buffer and organize imports when supported |
| `<leader>o` | Normal | Open the current file with `xdg-open` |

Formatting uses project-local tools through Conform:

- JavaScript/TypeScript/React/Astro: Biome and import organization
- Python: Ruff import organization and formatting
- Go: `goimports` and `gofmt`
- Lua: StyLua
- Shell: shfmt
- LSP fallback is used when configured formatters are unavailable

### Diagnostics

| Key | Action |
| --- | --- |
| `<leader>ne` | Next diagnostic |
| `<leader>pe` | Previous diagnostic |
| `[d` | Previous diagnostic in an LSP buffer |
| `]d` | Next diagnostic in an LSP buffer |
| `gl` | Show diagnostics for the current line |

### LSP

These mappings are available in buffers with an attached language server:

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `grr` | Find references |
| `K` | Show hover documentation |
| `gh` | Show hover documentation |
| `<leader>ca` | Code action |
| `<leader>ss` | Search symbols in the current file |
| `<leader>rn` | Rename symbol |
| `grn` | Rename symbol |

The built-in `gO` also lists symbols in the current document.

### Git

| Key | Action |
| --- | --- |
| `[c` | Previous Git hunk |
| `]c` | Next Git hunk |
| `<leader>gp` | Preview the current hunk |
| `<leader>gb` | Toggle current-line Git blame |
| `<leader>gd` | Toggle diff against the index |
| `<leader>gs` | Stage the current hunk |
| `<leader>gr` | Reset the current hunk |
| `<leader>gu` | Undo staging for the current hunk |

In a diff window, `[c` and `]c` navigate diff changes instead of GitSigns
hunks.

### Completion

| Key | Mode | Action |
| --- | --- | --- |
| `<C-Space>` | Insert | Trigger completion |
| `<CR>` | Insert | Confirm completion |
| `<Tab>` | Insert | Select next completion item |
| `<S-Tab>` | Insert | Select previous completion item |
| `<C-b>` | Insert | Scroll completion documentation up |
| `<C-f>` | Insert | Scroll completion documentation down |
| `<C-e>` | Insert | Abort completion |

## Plugin commands

### fzf.vim

| Command | Action |
| --- | --- |
| `:Files` | Find files |
| `:GitFiles` / `:GFiles` | Find tracked Git files |
| `:Buffers` | Search open buffers |
| `:Rg {pattern}` | Search with ripgrep once |
| `:RG {pattern}` | Live ripgrep search; reruns while typing |
| `:BLines` | Search lines in the current buffer |
| `:Lines` | Search lines in open buffers |

### NvimTree

| Command | Action |
| --- | --- |
| `:NvimTreeToggle` | Toggle the file tree |
| `:NvimTreeFocus` | Focus the file tree |
| `:NvimTreeFindFile` | Reveal the current file in the tree |

NvimTree's default mappings remain enabled in addition to the custom `h` and
`l` mappings.

### GitSigns

GitSigns commands use the form `:Gitsigns {action}`:

```vim
:Gitsigns preview_hunk
:Gitsigns diffthis
:Gitsigns stage_hunk
:Gitsigns reset_hunk
:Gitsigns undo_stage_hunk
:Gitsigns toggle_current_line_blame
:Gitsigns next_hunk
:Gitsigns prev_hunk
```

### Formatting and plugins

```vim
:ConformInfo       " Show configured formatters and the log file
:LspInfo           " Show attached language servers
:Mason             " Manage installed LSP servers and tools
:Lazy              " Manage plugins
:checkhealth       " Run Neovim health checks
```

There are no additional user-defined `:command` commands in this
configuration; the commands above come from the configured plugins or
Neovim itself.

## Essential built-in Vim/Neovim bindings

### Modes

| Key | Action |
| --- | --- |
| `i` | Insert before cursor |
| `a` | Insert after cursor |
| `I` | Insert at start of line |
| `A` | Insert at end of line |
| `o` | Open a line below and insert |
| `O` | Open a line above and insert |
| `Esc` | Return to Normal mode |
| `v` | Character-wise Visual mode |
| `V` | Line-wise Visual mode |
| `<C-v>` | Block-wise Visual mode |
| `:` | Enter command-line mode |

### Movement

| Key | Action |
| --- | --- |
| `h` `j` `k` `l` | Left, down, up, right |
| `w` / `b` | Next / previous word |
| `e` | End of word |
| `0` / `^` / `$` | Start / first nonblank / end of line |
| `gg` / `G` | Top / bottom of file |
| `{` / `}` | Previous / next paragraph |
| `%` | Jump between matching brackets |
| `f{char}` / `t{char}` | Find / move before a character on the line |
| `<C-d>` / `<C-u>` | Scroll down / up half a screen |
| `<C-f>` / `<C-b>` | Scroll down / up a full screen |
| `zz` | Center the current line |

### Editing

| Key | Action |
| --- | --- |
| `x` | Delete character |
| `dd` | Delete line |
| `D` | Delete to end of line |
| `yy` | Yank line |
| `p` / `P` | Paste after / before cursor |
| `u` | Undo |
| `<C-r>` | Redo |
| `.` | Repeat the last change |
| `>>` / `<<` | Indent / unindent line |
| `=` | Auto-indent motion or selection |
| `J` | Join the next line |
| `r{char}` | Replace one character |
| `ciw` | Change inside word |
| `ci"` | Change inside double quotes |
| `ca(` | Change around parentheses |
| `daw` | Delete around word |

Operators combine with motions. For example, `dw` deletes to the next word,
`y$` yanks to the end of the line, and `ci{` changes inside braces.

### Search and replace

| Key / Command | Action |
| --- | --- |
| `/pattern` | Search forward |
| `?pattern` | Search backward |
| `n` / `N` | Next / previous match |
| `*` / `#` | Search forward / backward for the word under the cursor |
| `:%s/old/new/g` | Replace in the whole file |
| `:s/old/new/g` | Replace on the current line |
| `:noh` | Clear search highlighting |

### Windows and splits

| Key / Command | Action |
| --- | --- |
| `<C-w>s` | Horizontal split |
| `<C-w>v` | Vertical split |
| `<C-w>w` | Cycle through windows |
| `<C-w>p` | Previous window |
| `<C-w>h/j/k/l` | Move to a window by direction |
| `<C-w>H/J/K/L` | Move the current window |
| `<C-w>q` | Close the current window |
| `<C-w>o` | Keep only the current window |
| `<C-w>=` | Equalize window sizes |
| `:split {file}` | Open a file in a horizontal split |
| `:vsplit {file}` | Open a file in a vertical split |

### Buffers and files

| Command | Action |
| --- | --- |
| `:edit {file}` | Open a file |
| `:enew` | Create an unnamed buffer |
| `:write` / `:w` | Save the current file |
| `:update` | Save only if modified |
| `:quit` / `:q` | Quit the current window |
| `:qall` / `:qa` | Quit Neovim |
| `:wall` / `:wa` | Save all files |
| `:bnext` / `:bn` | Next buffer |
| `:bprevious` / `:bp` | Previous buffer |
| `:buffer {name}` | Switch to a buffer |
| `:bdelete` / `:bd` | Delete a buffer |
| `:ls` | List buffers |

### Registers, marks, and macros

| Key | Action |
| --- | --- |
| `"ayy` | Yank a line into register `a` |
| `"ap` | Paste from register `a` |
| `:reg` | List registers |
| `"+y` / `"+p` | Copy / paste using the system clipboard |
| `qa` | Record a macro into register `a` |
| `q` | Stop recording a macro |
| `@a` | Run macro `a` |
| `@@` | Repeat the last macro |
| `ma` | Set mark `a` |
| `` `a `` | Jump to the exact position of mark `a` |
| `'a` | Jump to the line containing mark `a` |
| `:marks` | List marks |

### Folding

| Key | Action |
| --- | --- |
| `za` | Toggle the fold under the cursor |
| `zo` | Open the fold |
| `zc` | Close the fold |
| `zR` | Open all folds |
| `zM` | Close all folds |

## Useful inspection commands

```vim
:map <leader>       " Show leader mappings
:nmap <leader>      " Show Normal-mode leader mappings
:verbose nmap <leader>lf
:verbose nmap <leader>ss
:set filetype?
:set runtimepath?
:messages
```
