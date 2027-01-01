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
                "markdown",
                "markdown_inline",
                "yaml",
                "astro",
            })

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("EnableTreesitter", { clear = true }),
                callback = function(args)
                    local ok = pcall(vim.treesitter.start, args.buf)
                    if ok then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
}
