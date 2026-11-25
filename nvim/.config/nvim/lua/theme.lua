local M         = {}

local cmd       = vim.cmd

M.colors        = {
    fg_1 = "#8c8f92",
    fg_2 = "#5f5f63",
    mg_1 = "#414141",
    bg_1 = "#212121",
    bg_2 = "none",
    bg_2_b = "#121212",
    code_1 = "#658594",
    code_2 = "#5D8260",
    code_3 = "#CD614E"
}

local overrides = {
    Todo               = { fg = M.colors.bg_2_b, bg = M.colors.code_3, bold = true },
    cTodo              = { link = "Todo" },
    dTodo              = { link = "Todo" },
    csTodo             = { link = "Todo" },
    RenderMarkdownTodo = { link = "Todo" },

    Normal             = { ctermbg = "none", bg = "none" },
    NormalNC           = { ctermbg = "none", bg = "none" },
    StatusLineHidden   = { link = "Comment" },
    StatusLine         = { link = "Comment" },
    StatusLineNC       = { link = "Comment" },
    CursorLine         = { bg = "#1F1D2E" },

    CursorLineNr       = { fg = "#E0DEF4", bg = "#1F1D2E", bold = true },
    SignColumn         = { link = "CursorLine" },
    FoldColumn         = { link = "CursorLine" },
    LineNr             = { fg = "#6E6A86", bg = "#1F1D2E" },

    TelescopeSelection = { link = "PmenuSel" },
    TelescopeNormal    = { link = "PmenuBorder" },
}

function M.setup()
    vim.g.border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
    vim.diagnostic.config({ float = { border = "rounded" }, })
    vim.opt.pumborder = "rounded"

    vim.pack.add({ "https://github.com/rose-pine/neovim.git" })
    cmd.colorscheme("rose-pine")

    for group, opts in pairs(overrides) do
        vim.api.nvim_set_hl(0, group, opts)
    end
end

return M
