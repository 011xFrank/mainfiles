vim.lsp.inlay_hint.enable(false)

local keymap = vim.keymap -- for conciseness

-- Lazy wrapper so mini.extra is only required when a picker is actually used
local function lsp_pick(scope)
    return function()
        require("mini.extra").pickers.lsp({ scope = scope })
    end
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        local opts = { buffer = ev.buf, silent = true }

        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
        end

        local function trouble(mode, extra)
            return function()
                require("trouble").toggle(vim.tbl_extend("force", { mode = mode, focus = true }, extra or {}))
            end
        end
        map("n", "<leader>fS", lsp_pick("workspace_symbol"), "Workspace symbols")
        map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "See available code actions")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Smart rename")
        map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")
        map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, "Go to previous diagnostic")
        map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, "Go to next diagnostic")
        map("n", "K", function() vim.lsp.buf.hover({}) end, "Show documentation for what is under cursor")

        -- Trouble
        map("n", "gr", trouble("lsp_references"), "Show LSP references")
        map("n", "gd", trouble("lsp_definitions", { auto_jump = true }), "Show LSP definition")
        map("n", "gD", trouble("lsp_declarations", { auto_jump = true }), "Go to declaration")
        map("n", "gi", trouble("lsp_implementations", { auto_jump = true }), "Show LSP implementations")
        map("n", "gt", trouble("lsp_type_definitions", { auto_jump = true }), "Show LSP type definitions")
        map("n", "<leader>fs", trouble("lsp_document_symbols"), "Document symbols")
        map("n", "<leader>D", trouble("diagnostics", { filter = { buf = 0 } }), "Show buffer diagnostics")
        map("n", "<leader>fd", trouble("diagnostics"), "Show workspace diagnostics")
    end,
})

-- Replaces the stray hover()/signature_help() calls (see note 1)
vim.o.winborder = "double"

vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "× ",
            [vim.diagnostic.severity.WARN]  = "· ",
            [vim.diagnostic.severity.HINT]  = "H ",
            [vim.diagnostic.severity.INFO]  = "I ",
        },
    },
    jump = {
        on_jump = function(diagnostic, bufnr)
            if not diagnostic then return end
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
        end,
    },
    virtual_text = true,
    underline = false,
    update_in_insert = false,
    severity_sort = true,
})

vim.lsp.enable({ "ts_ls", "bashls", "lua_ls", "pyright", "clangd", "phpactor" })
