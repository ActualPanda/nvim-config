return {
    url = 'https://codeberg.org/ziglang/zig.vim',
    lazy = true,
    ft = { "zig", "zon" },
    config = function()
        vim.g.zig_fmt_parse_errors = 0
        vim.g.zig_fmt_autosave = 0

        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = { "*.zig", "*.zon" },
            callback = function(ev)
                vim.lsp.buf.format()
            end,
        })

        vim.lsp.config["zls"] = {
            cmd = { "zls" },
            filetypes = { "zig" },
            root_markers = { "build.zig" },
            settings = {},
        }
        vim.lsp.enable("zls")
    end,
}
