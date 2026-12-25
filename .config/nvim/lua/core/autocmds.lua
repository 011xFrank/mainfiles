-- When you open a file, you will be at the last position
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Show cursor line only in active window
local cursorGrp = vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd({ "InsertLeave", "WinEnter" },
    { pattern = "*", command = "set cursorline", group = cursorGrp })
vim.api.nvim_create_autocmd(
    { "InsertEnter", "WinLeave" },
    { pattern = "*", command = "set nocursorline", group = cursorGrp }
)

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        vim.api.nvim_set_hl(0, "Normal", { ctermbg = "none" })
    end,
})

vim.o.autowriteall = true
vim.api.nvim_create_autocmd({ "InsertLeavePre", "TextChanged", "TextChangedP" }, {
    pattern = "*",
    callback = function()
        vim.cmd("silent! write")
    end,
})

-- Resize splits when the window is resized
vim.api.nvim_create_autocmd("VimResized", {
    pattern = "*",
    command = "wincmd =",
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
    command = "checktime",
})

-- TOGGLE TERMINAL
local term_buf = nil
local term_win = nil

local function job_running(buf)
    return buf ~= nil and vim.api.nvim_buf_is_valid(buf) and vim.fn.jobwait({ vim.bo[buf].channel }, 0)[1] == -1
end

local function toggle_terminal()
    -- Hide the terminal if its window is still showing it
    if term_win and vim.api.nvim_win_is_valid(term_win) and vim.api.nvim_win_get_buf(term_win) == term_buf then
        local in_this_tab = vim.api.nvim_win_get_tabpage(term_win) == vim.api.nvim_get_current_tabpage()
        -- Hiding fails on the last window, so swap in an empty buffer
        if not pcall(vim.api.nvim_win_hide, term_win) then
            vim.cmd.enew()
        end
        term_win = nil
        if in_this_tab then
            return
        end
    end

    -- Throw away a dead terminal
    if term_buf and vim.api.nvim_buf_is_valid(term_buf) and not job_running(term_buf) then
        vim.api.nvim_buf_delete(term_buf, { force = true })
    end

    vim.cmd("botright 15split")
    term_win = vim.api.nvim_get_current_win()
    vim.wo[term_win].winfixheight = true -- keep height when equalizing splits

    if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
        vim.api.nvim_win_set_buf(term_win, term_buf)
    else
        vim.cmd.term()
        term_buf = vim.api.nvim_get_current_buf()
        vim.bo[term_buf].buflisted = false -- keep it out of :bnext
    end
end

vim.keymap.set({ "n", "t" }, "<A-t>", toggle_terminal, { desc = "Toggle terminal" })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- STATUSLINE
_G.get_lsp_status = function()
    local clients = (vim.lsp.get_clients or vim.lsp.get_active_clients)({ bufnr = 0 })
    local names = {}

    if #clients == 0 then
        return "No LSP"
    end

    for _, client in ipairs(clients) do
        table.insert(names, client.name)
    end

    return "LSP: " .. table.concat(names, ", ")
end

vim.opt.statusline = "%F %m %r %= %{v:lua.get_lsp_status()}   %y   %l:%c   %p%%"

local groups = {
    "DiagnosticUnderlineError",
    "DiagnosticUnderlineWarn",
    "DiagnosticUnderlineInfo",
    "DiagnosticUnderlineHint",
}

local function set_solid_diagnostic_underlines()
    for _, group in ipairs(groups) do
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        hl.undercurl = false
        hl.underline = true
        vim.api.nvim_set_hl(0, group, hl)
    end
end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = set_solid_diagnostic_underlines,
})

set_solid_diagnostic_underlines()
