vim.keymap.set("n", "<leader>lf", "<cmd>silent !stylua %<cr>", {
    buffer = true,
    silent = true,
})
