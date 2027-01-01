return {
    {
        "nvim-tree/nvim-tree.lua",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local function on_attach(bufnr)
                local api = require("nvim-tree.api")

                local function opts(desc)
                    return {
                        desc = "nvim-tree: " .. desc,
                        buffer = bufnr,
                        noremap = true,
                        silent = true,
                        nowait = true,
                    }
                end

                -- Keep all default nvim-tree mappings
                api.map.on_attach.default(bufnr)

                -- Zed/VSCode-style navigation: j/k move, l expands/opens, h collapses/goes up
                vim.keymap.set("n", "l", api.node.open.edit, opts("Expand folder / open file"))
                vim.keymap.set("n", "h", function()
                    local node = api.tree.get_node_under_cursor()
                    if node and node.type == "directory" and node.open then
                        api.node.open.edit()
                    else
                        api.node.navigate.parent()
                    end
                end, opts("Collapse folder / go to parent"))
            end

            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_netrw = true,
                -- Reuse an empty [No Name] buffer when opening the tree.
                hijack_unnamed_buffer_when_opening = true,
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
                on_attach = on_attach,
            })

            vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
        end,
    },
}
