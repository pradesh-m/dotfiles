-- Plugin keymaps live next to their plugin in lua/plugins/.
local map = vim.keymap.set

-- Syntax-aware selection. These used nvim-treesitter's incremental_selection,
-- which its main branch removed, so they now call Neovim's built-in an/in.
-- remap = true is required because an/in are themselves mappings.
map("n", "<leader>ss", "van", { remap = true, desc = "Select syntax node" })
map("x", "<leader>si", "an", { remap = true, desc = "Grow selection to parent node" })
map("x", "<leader>sd", "in", { remap = true, desc = "Shrink selection to child node" })

-- From friend: hlsearch is on by default and nothing else clears it quickly.
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- From friend: move selected lines, re-indenting as they go.
map("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })
