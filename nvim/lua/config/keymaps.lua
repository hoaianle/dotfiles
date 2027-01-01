vim.g.mapleader = " "

-- Global search using fzf
vim.keymap.set('n', '<C-p>', ':Files<CR>', { silent = true })

-- Search open buffers using fzf
vim.keymap.set('n', '<leader>f', ':Buffers<CR>', { silent = true })

-- Search project with ripgrep; press Enter to run the search
vim.keymap.set('n', '<leader>/', ':Rg<Space>', { silent = true, desc = 'Search project' })
vim.keymap.set('n', '<leader>sg', ':Rg<Space>', { silent = true, desc = 'Search project' })
vim.keymap.set('n', '<leader>gf', ':GitFiles<CR>', { silent = true, desc = 'Search tracked files' })
vim.keymap.set('n', '<leader>sb', ':BLines<CR>', { silent = true, desc = 'Search current buffer' })
vim.keymap.set('n', '<leader>sl', ':Lines<CR>', { silent = true, desc = 'Search open lines' })

-- Format the current buffer and organize imports when supported
vim.keymap.set('n', '<leader>lf', function()
    require('conform').format({
        async = true,
        lsp_format = 'fallback',
    })
end, { silent = true, desc = 'Format buffer' })

-- Editor-style buffer tabs (bufferline)
vim.keymap.set('n', '<Tab>', '<cmd>BufferLineCycleNext<cr>', { silent = true, desc = 'Next buffer tab' })
vim.keymap.set('n', '<S-Tab>', '<cmd>BufferLineCyclePrev<cr>', { silent = true, desc = 'Previous buffer tab' })

-- Close the active buffer tab by id; switch to another tab if one is open
vim.keymap.set('n', '<leader>bd', function()
    require('config.buffer').close_tab()
end, { silent = true, desc = 'Close current buffer tab' })

-- Close all buffer tabs
vim.keymap.set('n', '<leader>bD', function()
    require('config.buffer').close_all_tabs()
end, { silent = true, desc = 'Close all buffer tabs' })

-- Open current file with the system default application
vim.keymap.set('n', '<leader>o', function()
    local file = vim.api.nvim_buf_get_name(0)
    if file == '' or vim.fn.filereadable(file) == 0 then
        vim.notify('Current buffer is not a readable file', vim.log.levels.WARN)
        return
    end
    vim.fn.jobstart({ 'xdg-open', file }, { detach = true })
end, { silent = true, desc = 'Open current file with xdg-open' })

-- Navigate diagnostics
vim.keymap.set('n', '<leader>ne', function()
    vim.diagnostic.jump({ count = 1 })
end, { silent = true, desc = 'Next diagnostic' })
vim.keymap.set('n', '<leader>pe', function()
    vim.diagnostic.jump({ count = -1 })
end, { silent = true, desc = 'Previous diagnostic' })

-- Toggle comments using Neovim's built-in comment operator
vim.keymap.set('n', '<leader>c', 'gcc', { remap = true, desc = 'Toggle line comment' })
vim.keymap.set('x', '<leader>c', 'gc', { remap = true, desc = 'Toggle comment' })
