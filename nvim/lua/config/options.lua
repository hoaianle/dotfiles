vim.wo.number = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
-- Use the system clipboard for yank/paste (requires wl-clipboard on Wayland)
vim.opt.clipboard = "unnamedplus"

vim.opt.termguicolors = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false

-- Color theme integration for FZF and Batcat
vim.env.BAT_THEME = "base16"

vim.g.fzf_layout = { window = { width = 0.9, height = 0.6 } }

-- Use bat for rendering previews (batcat on Debian/Ubuntu, bat on Fedora)
local bat = vim.fn.executable("batcat") == 1 and "batcat" or "bat"
vim.env.FZF_PREVIEW_COMMAND = bat .. ' --style=plain --color=always --line-range :500 {}'
