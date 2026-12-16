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

    Normal              = {bg = "none", ctermbg = "none"},
    StatusLineHidden   = { link = "Comment" },
    StatusLine         = { link = "Comment" },
    StatusLineNC       = { link = "Comment" },
    CursorLine         = { link = "ColorColumn" },

    TabLineSel         = { bg = "none",  bold = true },
    TabLineModified    = { bg = "none" },

    TabLine            = { link = "Comment" },
    TabLineFill        = { bg = "none", bold = true },

    Pmenu              = {bg = "none", ctermbg = "none"},
    FloatBorder        = { fg = "#3a3a3a", bg = "none" },
    PmenuBorder        = { link = "FloatBorder"},
    TelescopeBorder    = { link = "FloatBorder"},
    PmenuSel           = {link = "CursorLine"},

    TelescopeSelection = { link = "PmenuSel" },
}

function M.setup()
    vim.g.border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
    vim.diagnostic.config({ float = { border = "rounded" }, })
    vim.opt.pumborder = "rounded"

    cmd.colorscheme("habamax")

    for group, opts in pairs(overrides) do
        vim.api.nvim_set_hl(0, group, opts)
    end
end

return M
