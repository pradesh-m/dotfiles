-- From friend: pickers, file explorer and lazygit window.
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        explorer = {},
        picker = {
            sources = {
                -- From friend: without this, everything under .config in this
                -- very repo is invisible, because dotfiles count as hidden.
                files = { hidden = true },
                grep = { hidden = true },
                explorer = { hidden = true },
            },
        },
    },
    keys = {
        { "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
        { "<leader>fg", function() Snacks.picker.grep() end, desc = "Search text in project" },
        { "<leader>fo", function() Snacks.picker.buffers() end, desc = "Find open buffers" },
        { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find config file" },
        { "<leader>fh", function() Snacks.picker.help() end, desc = "Search help" },
        { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Search keymaps" },
        { "<leader>ee", function() Snacks.explorer() end, desc = "Toggle file explorer" },
        { "<leader>ld", function() Snacks.picker.diagnostics() end, desc = "List diagnostics" },
        { "<leader>lg", function() Snacks.lazygit() end, desc = "Open lazygit" },
    },
}
