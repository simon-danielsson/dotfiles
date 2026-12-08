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

            local hl = bufnr == current and "TabLineSel" or "TabLine"

            local indicator = ""
            if vim.bo[bufnr].modified then
                indicator = "%#TabLineModified#●%#" .. hl .. "# "
            end

            table.insert(items, "%#" .. hl .. "# " .. indicator .. name .. " ")
        end
    end

    return table.concat(items, "") .. "%#TabLineFill#"
end

function M.setup()
    vim.o.showtabline = 2
    vim.o.tabline = "%!v:lua.require'bufferline'.get_tabline()"

    vim.api.nvim_set_hl(0, "TabLineModified", {
        fg = "#cd614e",
        bold = true,
    })
end

M.get_tabline = get_tabline

return M
