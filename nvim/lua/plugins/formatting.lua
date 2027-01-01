return {
    {
        "stevearc/conform.nvim",
        lazy = false,
        opts = {
            formatters_by_ft = {
                javascript = { "biome-organize-imports", "biome", lsp_format = "fallback" },
                javascriptreact = { "biome-organize-imports", "biome", lsp_format = "fallback" },
                typescript = { "biome-organize-imports", "biome", lsp_format = "fallback" },
                typescriptreact = { "biome-organize-imports", "biome", lsp_format = "fallback" },
                json = { "biome", lsp_format = "fallback" },
                jsonc = { "biome", lsp_format = "fallback" },
                css = { "biome", lsp_format = "fallback" },
                html = { "biome", lsp_format = "fallback" },
                astro = { "biome-organize-imports", "biome", lsp_format = "fallback" },
                lua = { "stylua", lsp_format = "fallback" },
                python = { "ruff_organize_imports", "ruff_format", lsp_format = "fallback" },
                go = { "goimports", "gofmt", lsp_format = "fallback" },
                sh = { "shfmt", lsp_format = "fallback" },
                bash = { "shfmt", lsp_format = "fallback" },
            },
        },
    },
}
