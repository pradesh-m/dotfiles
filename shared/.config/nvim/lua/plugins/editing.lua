-- From friend: small editing helpers, all on their default settings.
return {
    {
        "nvim-mini/mini.nvim",
        config = function()
            require("mini.icons").setup({}) -- file icons for the pickers and explorer
            require("mini.surround").setup({}) -- sa/sd/sr: add, delete, replace brackets or quotes
            require("mini.diff").setup({}) -- git change marks beside the line numbers
            -- mini.ai is left out on purpose: it would take over my af/if and the
            -- built-in an/in that <leader>ss/si/sd rely on.
        end,
    },
    -- Copies each file's existing indentation; 4 spaces is only the fallback.
    { "nmac427/guess-indent.nvim", opts = {} },
}
