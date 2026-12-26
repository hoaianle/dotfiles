return {
    {
        "nvim-tree/nvim-tree.lua",
        lazy = false,
        config = function()
            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_netrw = true,
                update_focused_file = { enable = true },
                view = { width = 32 },
                git = { enable = true },
                -- No nerd font installed: use plain text instead of glyph icons
                renderer = {
                    icons = {
                        show = {
                            file = false,
                            folder = false,
                            folder_arrow = false,
                            git = false,
                            modified = false,
                            hidden = false,
                            diagnostics = false,
                            bookmarks = false,
                        },
                        symlink_arrow = " -> ",
                    },
                    indent_markers = {
                        enable = true,
                        inline_arrows = false,
                        icons = {
                            corner = "|",
                            edge = "|",
                            item = "|",
                            bottom = "-",
                            none = " ",
                        },
                    },
                },
            })

            vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
        end,
    },
}
