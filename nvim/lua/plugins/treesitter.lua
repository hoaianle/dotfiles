return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            -- Parsers used for syntax highlighting inside LSP hover popups (markdown code fences)
            require("nvim-treesitter").install({
                "lua",
                "python",
                "go",
                "bash",
                "javascript",
                "typescript",
                "tsx",
                "html",
                "css",
                "json",
            })
        end,
    },
}
