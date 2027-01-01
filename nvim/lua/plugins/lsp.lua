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

            -- Pick the TypeScript server based on the workspace's TypeScript version:
            -- TS 7+ -> official `tsc --lsp`; older/missing -> legacy `ts_ls` (tsserver)
            local function root_from(root_dir, bufnr)
                if type(root_dir) == "function" then
                    local root
                    root_dir(bufnr, function(dir)
                        root = dir
                    end)
                    return root
                elseif type(root_dir) == "string" then
                    return root_dir
                end
            end

            local function workspace_ts_major(bufnr)
                local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
                while dir and dir ~= "" do
                    local pkg = vim.fs.joinpath(dir, "node_modules", "typescript", "package.json")
                    local file = io.open(pkg, "r")
                    if file then
                        local content = file:read("*a")
                        file:close()
                        local ok, decoded = pcall(vim.json.decode, content)
                        if ok and type(decoded) == "table" and type(decoded.version) == "string" then
                            return tonumber(decoded.version:match("^(%d+)"))
                        end
                    end
                    local parent = vim.fs.dirname(dir)
                    if parent == dir or not parent then
                        break
                    end
                    dir = parent
                end
                return nil
            end

            local ts_ls_root = vim.lsp.config["ts_ls"].root_dir
            local tsc_root = vim.lsp.config["tsc"].root_dir

            vim.lsp.config("ts_ls", {
                root_dir = function(bufnr, on_dir)
                    local root = root_from(ts_ls_root, bufnr)
                    if not root then
                        return
                    end
                    local major = workspace_ts_major(bufnr)
                    if major and major >= 7 then
                        return
                    end
                    on_dir(root)
                end,
            })

            vim.lsp.config("tsc", {
                root_dir = function(bufnr, on_dir)
                    local root = root_from(tsc_root, bufnr)
                    if not root then
                        return
                    end
                    local major = workspace_ts_major(bufnr)
                    if not major or major < 7 then
                        return
                    end
                    on_dir(root)
                end,
            })

            -- Nerd Font diagnostic signs
            vim.diagnostic.config({
                virtual_text = { spacing = 2, source = "if_many" },
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "",
                        [vim.diagnostic.severity.WARN] = "",
                        [vim.diagnostic.severity.INFO] = "",
                        [vim.diagnostic.severity.HINT] = "",
                    },
                },
                underline = true,
                update_in_insert = false,
                severity_sort = true,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local bufnr = args.buf
                    -- Disable LSP document color (e.g. CSS color swatches)
                    vim.lsp.document_color.enable(false, { bufnr = bufnr })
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
                    map("n", "<leader>ss", vim.lsp.buf.document_symbol, "Search symbols in file")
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
                "tsc",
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
