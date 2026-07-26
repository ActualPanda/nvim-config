vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'lua' },
    callback = function()
        vim.treesitter.start()
        vim.keymap.set('n', '<leader>lf', '<cmd>silent !stylua %<cr>', {
            buffer = true,
            silent = true,
        })
    end,
})
