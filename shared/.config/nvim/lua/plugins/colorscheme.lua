return {
    "neanias/everforest-nvim",
    version = false,
    lazy = false,
    priority = 1000, -- load before other plugins
    opts = { background = "hard" },
    config = function(_, opts)
        require("everforest").setup(opts)
        vim.cmd.colorscheme("everforest")
    end,
}
