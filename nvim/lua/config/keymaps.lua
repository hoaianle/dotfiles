vim.g.mapleader = " "

-- Global search using fzf
vim.keymap.set('n', '<C-p>', ':Files<CR>', { silent = true })

-- Search open buffers using fzf
vim.keymap.set('n', '<leader>f', ':Buffers<CR>', { silent = true })

-- Editor-style buffer tabs (bufferline)
vim.keymap.set('n', '<Tab>', '<cmd>BufferLineCycleNext<cr>', { silent = true, desc = 'Next buffer tab' })
vim.keymap.set('n', '<S-Tab>', '<cmd>BufferLineCyclePrev<cr>', { silent = true, desc = 'Previous buffer tab' })
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<cr>', { silent = true, desc = 'Close current buffer' })
