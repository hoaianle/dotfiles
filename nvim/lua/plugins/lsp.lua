return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            local capabilities = vim.lsp.protocol.make_client_capabilities()
            capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
            vim.lsp.config("*", { capabilities = capabilities })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                        workspace = { checkThirdParty = false },
                        telemetry = { enable = false },
                    },
                },
            })

            -- Plain ASCII diagnostic signs for terminals without a nerd font
            vim.diagnostic.config({
                virtual_text = { spacing = 2, source = "if_many" },
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "E",
                        [vim.diagnostic.severity.WARN] = "W",
                        [vim.diagnostic.severity.INFO] = "I",
                        [vim.diagnostic.severity.HINT] = "H",
                    },
                },
                underline = true,
                update_in_insert = false,
                severity_sort = true,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local bufnr = args.buf
                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
                    end

                    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
                    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("n", "grr", vim.lsp.buf.references, "Show all references")
                    map("n", "K", vim.lsp.buf.hover, "Hover documentation")
                    map("n", "gh", vim.lsp.buf.hover, "Hover documentation")
                    map("n", "gl", vim.diagnostic.open_float, "Show line diagnostics")
                    map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
                    map("n", "grn", vim.lsp.buf.rename, "Rename symbol")
                    map("n", "<leader>lf", function()
                        vim.lsp.buf.format({ bufnr = bufnr })
                    end, "Format buffer")
                    map("n", "[d", function()
                        vim.diagnostic.jump({ count = -1 })
                    end, "Previous diagnostic")
                    map("n", "]d", function()
                        vim.diagnostic.jump({ count = 1 })
                    end, "Next diagnostic")
                end,
            })
        end,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                "lua_ls",
                "pyright",
                "ts_ls",
                "gopls",
                "bashls",
                "html",
                "cssls",
            },
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    },
}
