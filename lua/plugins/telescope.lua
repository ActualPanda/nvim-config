return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install',
        },
    },
    keys = {
        {
            '<leader>ff',
            function()
                require('telescope.builtin').find_files()
            end,
            mode = 'n',
            desc = 'Telescope - Find Files',
        },
        {
            '<leader>fg',
            function()
                require('telescope.builtin').live_grep()
            end,
            mode = 'n',
            desc = 'Telescope - Live Grep',
        },
        {
            '<leader>fb',
            function()
                require('telescope.builtin').buffers()
            end,
            mode = 'n',
            desc = 'Telescope - Buffers',
        },
        {
            '<leader>fh',
            function()
                require('telescope.builtin').help_tags()
            end,
            mode = 'n',
            desc = 'Telescope - Help Tags',
        },
    },
}
