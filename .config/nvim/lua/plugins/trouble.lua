return {
    "folke/trouble.nvim",
    opts = {
        focus = true,
        keys = {
            ["<c-space>"] = "jump_close", -- jump to the item and close the list
        },
    },
    cmd = "Trouble",
    keys = {
        { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>",                desc = "Symbols Outline (Trouble)" },
        { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP Definitions / References (Trouble)" },
        { "<leader>xL", "<cmd>Trouble loclist toggle<cr>",                            desc = "Location List (Trouble)" },
        { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>",                             desc = "Quickfix List (Trouble)" },
    },
}
