-- regex is only here because the snacks search picker highlights with it.
local parsers = { "c", "lua", "python", "javascript", "vim", "vimdoc", "query", "regex" }

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false, -- main does not support lazy loading
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")
            ts.install(parsers) -- skips the ones already installed

            -- main no longer turns highlighting on, and it dropped auto_install.
            -- This does both: start highlighting, fetching the parser if needed.
            vim.api.nvim_create_autocmd("FileType", {
                desc = "Start treesitter highlighting",
                group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
                callback = function(args)
                    local buf, ft = args.buf, args.match
                    if pcall(vim.treesitter.start, buf) then return end

                    local lang = vim.treesitter.language.get_lang(ft) or ft
                    if not vim.list_contains(ts.get_available(), lang) then return end
                    ts.install(lang):await(vim.schedule_wrap(function()
                        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == ft then
                            pcall(vim.treesitter.start, buf, lang)
                        end
                    end))
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                    selection_modes = {
                        ["@parameter.outer"] = "v",
                        ["@function.outer"] = "V",
                        ["@class.outer"] = "<c-v>",
                    },
                    include_surrounding_whitespace = true,
                },
            })

            local function select(key, query, group, desc)
                vim.keymap.set({ "x", "o" }, key, function()
                    require("nvim-treesitter-textobjects.select").select_textobject(query, group)
                end, { desc = desc })
            end

            select("af", "@function.outer", "textobjects", "Select whole function")
            select("if", "@function.inner", "textobjects", "Select inside function")
            select("ac", "@class.outer", "textobjects", "Select whole class")
            select("ic", "@class.inner", "textobjects", "Select inner part of a class region")
            select("as", "@local.scope", "locals", "Select language scope")
        end,
    },
}
