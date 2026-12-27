return {
    {
        "nvim-tree/nvim-tree.lua",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_netrw = true,
                update_focused_file = { enable = true },
                view = { width = 32 },
                git = { enable = true },
                -- Keep the sidebar visible when opening/switching Neovim tabs
                tab = {
                    sync = { open = true },
                },
                renderer = {
                    indent_markers = { enable = true },
                },
            })

            vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
        end,
    },
}
