return {
    'stevearc/oil.nvim',
    opts = {},
    dependencies = { { 'nvim-tree/nvim-web-devicons', opts = {} } },
    lazy = false,
    keys = {
        { '-', '<cmd>Oil<cr>', mode = 'n', desc = 'Oil - Open parent directory' },
    },
}
