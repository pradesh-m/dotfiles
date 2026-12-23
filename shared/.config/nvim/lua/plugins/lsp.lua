return {
    {
        -- Supplies the per-server settings that vim.lsp.enable() reads.
        -- blink.cmp adds its completion capabilities to every server itself.
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.enable({ "clangd", "pyright", "ts_ls", "lua_ls" })

            -- From friend: Neovim has no built-in key for formatting a whole file.
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("lsp-keymaps", { clear = true }),
                callback = function(args)
                    vim.keymap.set("n", "<leader>mp", function()
                        vim.lsp.buf.format({ async = true })
                    end, { buffer = args.buf, silent = true, desc = "Format buffer" })
                end,
            })
        end,
    },
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
}
