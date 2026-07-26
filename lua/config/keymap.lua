local wk = require('which-key')

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

vim.keymap.set({ 't', 'i' }, 'jk', '<C-\\><C-n>', { desc = 'Exit insert mode' })


-- lsp related keymaps
wk.add({
    { '<leader>l', group = 'lsp' },
    { "<leader>w" , group =  "window" },
    {
        '<leader>lh',
        function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end,
        desc = 'LSP - Toggle Inlay Hints',
    },
    { '<leader>lf', '<cmd>lua vim.lsp.buf.format()<cr>', desc = 'LSP - Format' },
    { "<leader>ws", "<cmd>split<cr>", desc = "Window - Split" },
    { "<leader>wv", "<cmd>vsplit<cr>", desc = "Window - Vertical Split" },
    { "<leader>wq", "<cmd>quit<cr>" , desc = "Window - Quit" },
})

vim.keymap.set({ 'n' }, '<leader>ws', '<cmd>split<cr>', { desc = 'Window - Split' })
vim.keymap.set({ 'n' }, '<leader>wv', '<cmd>vsplit<cr>', { desc = 'Window - Vertical Split' })
vim.keymap.set({ 'n' }, '<leader>wq', '<cmd>quit<cr>', { desc = 'Window - Quit' })

vim.keymap.set({ 'n' }, '<leader>lh', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'LSP - Toggle Inlay Hints' })

vim.keymap.set({ 'n' }, '<leader>lf', '<cmd>lua vim.lsp.buf.format()<cr>', { desc = 'LSP - Format' })

local commands = {
    {
        mode = { 'n', 'v' },
        old = 'gra',
        new = '<leader>la',
        command = '<cmd>lua vim.lsp.buf.code_action({ apply = false })<cr>',
        desc = 'LSP - Code Action',
    },
    {
        mode = { 'n' },
        old = 'gri',
        new = '<leader>li',
        command = '<cmd>lua vim.lsp.buf.implementation()<cr>',
        desc = 'LSP - Implementaion',
    },
    {
        mode = { 'n' },
        old = 'grn',
        new = '<leader>ln',
        command = '<cmd>lua vim.lsp.buf.rename()<cr>',
        desc = 'LSP - Rename',
    },
    {
        mode = { 'n' },
        old = 'grr',
        new = '<leader>lr',
        command = '<cmd>lua vim.lsp.buf.references()<cr>',
        desc = 'LSP - References',
    },
    {
        mode = { 'n' },
        old = 'grt',
        new = '<leader>lt',
        command = '<cmd>lua vim.lsp.buf.type_definition()<cr>',
        desc = 'LSP - Type Definition',
    },
    {
        mode = { 'n' },
        old = 'grx',
        new = '<leader>lx',
        command = '<cmd>lua vim.lsp.codelens.run()<cr>',
        desc = 'LSP - Codelens',
    },
    {
        mode = { 'n' },
        old = 'gO',
        new = '<leader>lO',
        command = '<cmd>lua vim.lsp.buf.document_symbols()<cr>',
        desc = 'LSP - Document Symbols',
    },
}

for k, v in pairs(commands) do
    vim.keymap.set(v.mode, v.old, function()
        print('Use ' .. v.new)
    end, { desc = 'Old Command' })
    vim.keymap.set(v.mode, v.new, v.command, { desc = v.desc })
    wk.add({
        { v.new, v.command, desc = v.desc },
    })
end
