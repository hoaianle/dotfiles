return {
    {
        "akinsho/bufferline.nvim",
        version = "*",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("bufferline").setup({
                options = {
                    mode = "buffers",
                    diagnostics = "nvim_lsp",
                    show_close_icon = false,
                    show_buffer_close_icons = true,
                    always_show_bufferline = true,
                    separator_style = "slant",
                    close_command = function(bufnr)
                        require("config.buffer").close_tab(bufnr)
                    end,
                    right_mouse_command = function(bufnr)
                        require("config.buffer").close_tab(bufnr)
                    end,
                    offsets = {
                        {
                            filetype = "NvimTree",
                            text = "Explorer",
                            text_align = "left",
                            separator = true,
                        },
                    },
                },
            })
        end,
    },
}
