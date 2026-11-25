local M = {}

local function get_tabline()
    local buffers = vim.api.nvim_list_bufs()
    local current = vim.api.nvim_get_current_buf()
    local items = {}

    for _, bufnr in ipairs(buffers) do
        if vim.api.nvim_buf_is_valid(bufnr)
            and vim.api.nvim_buf_is_loaded(bufnr)
            and vim.bo[bufnr].buflisted then
            local name = vim.api.nvim_buf_get_name(bufnr)
            name = name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":t")

            local hl = bufnr == current and "%#TabLineSel#" or "%#TabLine#"

            table.insert(items, hl .. " " .. name .. " ")
        end
    end

    if #items <= 1 then
        return ""
    end

    return table.concat(items, "") .. "%#TabLineFill#"
end

function M.setup()
    vim.o.showtabline = 2
    vim.o.tabline = "%!v:lua.require'bufferline'.get_tabline()"
end

M.get_tabline = get_tabline

return M
