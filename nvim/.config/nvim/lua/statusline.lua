local M = {}

function M.setup()
    vim.o.laststatus = 3

    vim.o.statusline = "%#StatusLine#%F%=%l:%c %P"

    vim.api.nvim_create_autocmd({ "TermClose", "BufEnter" }, {
        pattern = "*",
        callback = function(args)
            if vim.bo[args.buf].buftype ~= "terminal" then
                vim.o.laststatus = 3
            end
        end,
    })

    vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
        pattern = "*",
        callback = function(args)
            if vim.bo[args.buf].buftype == "terminal" then
                vim.o.laststatus = 0
            end
        end,
    })
end

return M
