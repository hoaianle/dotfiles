vim.wo.number = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.showtabline = 2
-- Use the system clipboard for yank/paste (requires wl-clipboard on Wayland)
vim.opt.clipboard = "unnamedplus"
-- vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.inccommand = "split"

-- Show whitespace characters only while in visual/select mode (Zed-like)
vim.opt.listchars = {
    space = "·",
    tab = "→ ",
    trail = "·",
    nbsp = "␣",
}
vim.opt.list = false

local function is_visual_mode(mode)
    return mode == "v" or mode == "V" or mode == "\22"
        or mode == "s" or mode == "S" or mode == "\19"
end

local whitespace_prev = {}

vim.api.nvim_create_autocmd("ModeChanged", {
    group = vim.api.nvim_create_augroup("ShowWhitespaceOnVisual", { clear = true }),
    callback = function(args)
        local old_mode, new_mode = args.match:match("^(.-):(.*)$")
        local was_visual = is_visual_mode(old_mode)
        local now_visual = is_visual_mode(new_mode)

        if not was_visual and now_visual then
            local win = vim.api.nvim_get_current_win()
            whitespace_prev[win] = vim.wo[win].list
            vim.wo[win].list = true
        elseif was_visual and not now_visual then
            local win = vim.api.nvim_get_current_win()
            if whitespace_prev[win] ~= nil then
                vim.wo[win].list = whitespace_prev[win]
                whitespace_prev[win] = nil
            end
        end
    end,
})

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
