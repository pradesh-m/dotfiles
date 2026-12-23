# Neovim guide

For someone new to Neovim. It describes the config in this repo.

How keys are written:

- `<leader>` is the **Space** bar. `<leader>ff` means Space, then f, then f.
- `Ctrl-x` means hold Ctrl and press x.
- `:something` means type it, colon included, then press Enter.

**Lost?** Press `Esc` a few times, then `<leader>fk` to search every keymap.

1. [What everything is](#1-what-everything-is)
2. [Survival basics](#2-survival-basics)
3. [Keymaps by task](#3-keymaps-by-task)
4. [15-minute walkthrough](#4-15-minute-walkthrough)
5. [Changing things](#5-changing-things)
6. [Cheat sheet](#6-cheat-sheet)

---

## 1. What everything is

### Tools

| Tool | What it does | From |
|---|---|---|
| Neovim | The text editor. It runs inside a terminal. | me |
| Ghostty | The terminal app, set to the MesloLGS Nerd Font Mono font at size 19. | font from me, colors from friend |
| Nerd Font | A font with extra icons added, so file icons show properly. | me |
| fish | A shell (the program that runs your commands). Optional; not in the Brewfile. | me |
| stow | Links the files in this repo to where each app looks for them. | me |
| ripgrep, fd | Fast search: ripgrep looks inside files, fd looks at file names. | friend (snacks uses them) |
| lazygit | A visual screen for git, which tracks changes to your files. | friend |
| tree-sitter-cli | Builds the parsers used for highlighting. | needed by treesitter |
| node | Runs JavaScript. Two of the language servers need it. | needed by servers |

A **language server** is a helper program that understands one language. It gives
Neovim autocomplete, errors, go to definition and rename. The link between the two
is called **LSP** (Language Server Protocol).

| Server | Language | From |
|---|---|---|
| clangd | C | me |
| pyright | Python | friend |
| ts_ls | JavaScript | friend |
| lua_ls | Lua | friend |

### Files

All of these are in `shared/.config/nvim/`.

| File | What it holds | From |
|---|---|---|
| `init.lua` | The starting point. It loads the other files. | layout from friend |
| `lua/config/opts.lua` | Editor settings, such as line numbers and tab size. | me, plus 3 from friend |
| `lua/config/keys.lua` | General keymaps. | both |
| `lua/config/cmds.lua` | Things that run by themselves, such as the copy flash. | friend |
| `lua/config/lazy.lua` | Starts the plugin manager. | me |
| `lua/plugins/*.lua` | Plugins, one file per topic. | both |
| `lazy-lock.json` | The exact version of every plugin. Written for you; commit it. | generated |

The 3 settings from my friend are `smartcase`, `undofile` and `signcolumn`.

### Plugins

| Plugin | What it does | From |
|---|---|---|
| lazy.nvim | Installs and updates the other plugins. | me |
| everforest-nvim | The color theme, using its "hard" (darker) background. | me |
| blink.cmp | The autocomplete menu. | me |
| friendly-snippets | Ready-made code templates for that menu. | me |
| nvim-lspconfig | Knows how to start each language server. | me |
| lazydev.nvim | Better autocomplete when editing this config. | me |
| nvim-treesitter | Installs parsers, which read code structure for accurate highlighting. | me |
| nvim-treesitter-textobjects | Lets you select whole functions and classes. | me |
| snacks.nvim | File and text search, file explorer, lazygit window. | friend |
| mini.nvim | Three parts are on: icons, surround (brackets and quotes) and diff (git marks). | friend |
| guess-indent.nvim | Matches the indentation a file already uses. | friend |

---

## 2. Survival basics

### Modes

Keys do different things in different modes. This is the main idea in Vim.

| Mode | For | How to enter |
|---|---|---|
| Normal | Moving around and giving commands. You start here. | `Esc` |
| Insert | Typing text. | `i` |
| Visual | Selecting text. | `v` (characters), `V` (lines), `Ctrl-v` (block) |
| Command | Commands such as save. | `:` |

### Moving (normal mode)

| Key | Goes |
|---|---|
| `h` `j` `k` `l` | left, down, up, right (arrow keys work too) |
| `w` / `b` | next / previous word |
| `0` / `$` | start / end of line |
| `gg` / `G` | top / bottom of file |
| `12G` | to line 12 |
| `5j` | down 5 lines |
| `Ctrl-d` / `Ctrl-u` | half a page down / up |
| `Ctrl-o` / `Ctrl-i` | back / forward to where you were |

The numbers on the left count lines away from the cursor. That tells you what to
type for jumps like `5j`. The cursor line stays in the middle of the screen.

### Editing (normal mode)

| Key | Does |
|---|---|
| `i` / `a` | type before / after the cursor |
| `o` / `O` | new line below / above |
| `x` | delete one character |
| `dd` | cut the line |
| `yy` | copy ("yank") the line |
| `p` | paste |
| `ciw` | replace the word under the cursor |
| `u` / `Ctrl-r` | undo / redo |
| `.` | repeat the last change |

Many commands are an action plus a target. `d` is delete, `c` is change and `y` is
copy. `iw` is a word, `i"` is inside quotes and `if` is inside a function. So `di"`
deletes what is inside the quotes.

Copying and cutting use the normal Mac clipboard. **Deleting also replaces what is
on the clipboard.** To delete without that, type `"_` first, as in `"_dd`.

### Saving and quitting

| Type | Does |
|---|---|
| `:w` | save |
| `:q` | close the window; the last one quits Neovim |
| `:wq` | save and quit |
| `:q!` | quit and throw away changes |
| `:qa` | quit everything |

Undo history is kept after you close a file, so `u` still works the next day.

---

## 3. Keymaps by task

"Built-in" means it comes with Neovim.

### Find things

| Key | Does | From |
|---|---|---|
| `<leader>ff` | find a file by name | friend |
| `<leader>fg` | search text in all files | friend |
| `<leader>fo` | switch between open files | friend |
| `<leader>fc` | find a file in this config | friend |
| `<leader>fh` | search Neovim's help | friend |
| `<leader>fk` | search all keymaps | friend |
| `<leader>ee` | open or close the file explorer | friend |
| `/word` then Enter | search in this file; `n` next, `N` previous | built-in |
| `*` | search for the word under the cursor | built-in |
| `Esc` | clear search highlighting | friend |

Searches ignore capitals unless you type one.

In a search window: `Ctrl-j` / `Ctrl-k` move, Enter opens, `Ctrl-v` opens side by
side, `Esc` twice closes.

In the explorer: `l` opens, `h` closes a folder, `a` adds, `r` renames, `d` deletes,
`H` hides or shows dotfiles.

### Understand and change code

These need a language server.

| Key | Does | From |
|---|---|---|
| `Ctrl-]` | go to definition; `Ctrl-t` goes back | built-in |
| `K` | show help for the thing under the cursor | built-in |
| `grn` | rename everywhere | built-in |
| `grr` | list everywhere it is used | built-in |
| `gra` | show suggested fixes | built-in |
| `gO` | outline of this file | built-in |
| `]d` / `[d` | next / previous problem | built-in |
| `<leader>ld` | list all problems | friend |
| `<leader>mp` | format the file (C, JavaScript, Lua) | friend |

Pyright cannot format, so `<leader>mp` does nothing useful in Python files.

### Autocomplete (while typing)

| Key | Does | From |
|---|---|---|
| `Tab` | accept; then jump to the next blank in a template | me |
| `Shift-Tab` | previous blank | me |
| `Ctrl-n` / `Ctrl-p` | next / previous choice | me |
| `Ctrl-Space` | open the menu | me |
| `Ctrl-e` | close the menu | me |
| `Ctrl-f` / `Ctrl-b` | scroll the help text | me |

### Select code

| Key | Does | From |
|---|---|---|
| `<leader>ss` | select the piece of code under the cursor | me |
| `<leader>si` | then grow the selection | me |
| `<leader>sd` | then shrink it | me |
| `af` / `if` | whole function / inside it | me |
| `ac` / `ic` | whole class / inside it | me |
| `as` | the surrounding scope (block) | me |

Use the last three rows after `v`, `d`, `c` or `y`. `daf` deletes a function.

`as` normally means "a sentence" in Vim. Here it means scope.
The old `<leader>sc` is gone because Neovim has no matching feature. `vas` is the
closest thing.

### Edit faster

| Key | Does | From |
|---|---|---|
| `J` / `K` | move the selected lines down / up (visual mode) | friend |
| `gcc` | comment or uncomment a line | built-in |
| `gc` | the same for a selection | built-in |
| `saiw"` | put quotes around a word | friend |
| `sd"` | remove the surrounding quotes | friend |
| `sr"'` | change `"` to `'` | friend |

Surround keys start with `s`, so Vim's own `s` command is off. Use `cl` instead.

### Git

| Key | Does | From |
|---|---|---|
| `<leader>lg` | open lazygit | friend |
| `]h` / `[h` | next / previous changed part of the file | friend |
| `gHgh` | undo the changed part under the cursor | friend |

### Windows

| Key | Does | From |
|---|---|---|
| `:vsplit` / `:split` | split side by side / top and bottom | built-in |
| `Ctrl-w` then `h` `j` `k` `l` | move between splits | built-in |
| `Ctrl-w` then `q` | close a split | built-in |

---

## 4. 15-minute walkthrough

This uses a throwaway folder. Paste this into a terminal:

```sh
mkdir -p ~/nvim-practice && cd ~/nvim-practice
git init
git config user.name "Practice"
git config user.email "practice@example.com"
printf 'def greet(name):\n    return "Hello " + name\n' > helpers.py
printf 'from helpers import greet\n\nprint(greet("world"))\n' > main.py
git add . && git commit -m "Start"
nvim
```

**1. Find a file (1 min).** Press `<leader>ff`, type `main`, press Enter.

**2. Edit (3 min).** Press `G` to go to the last line, then `o` for a new line.
Type `print("bye")` and press `Esc`. Press `u` to undo and `Ctrl-r` to redo.
Save with `:w`.

**3. Autocomplete (2 min).** Press `o` and type `print(gre`. A menu opens. Press
`Tab` to accept `greet`. Its brackets are added for you, with the cursor inside them.
Finish the line so it reads `print(greet("me"))`. Press `Esc`, then `:w`.

**4. Go to definition (2 min).** Put the cursor on `greet` and press `Ctrl-]`. You
land in `helpers.py`. Press `K` to see its help, then `Ctrl-t` to go back.

**5. Rename (2 min).** With the cursor on `greet`, press `grn`. Press `Ctrl-u` to
clear the old name, type `say_hello` and press Enter. Both files change. Save both
with `:wa`.

**6. Search the project (2 min).** Press `<leader>fg` and type `say_hello`. Move with
`Ctrl-j` and `Ctrl-k`, and press Enter to open a match.

**7. Commit with lazygit (3 min).** Press `<leader>lg`. If a welcome message appears,
press Enter to close it. Press `2` for the Files panel.
Press `a` to stage everything (mark it for the commit). Press `c`, type a message and
press Enter. Press `q` to leave.

Quit with `:qa`. When you are finished with it, you can delete `~/nvim-practice`.

---

## 5. Changing things

The files in `~/.config/nvim` are links to this repo, so editing either one is the
same. Press `<leader>fc` to open one. Restart Neovim after a change, then commit it.

**Change a setting.** Edit `lua/config/opts.lua`. To turn off relative line numbers,
set `vim.opt.relativenumber = false`. Look up any setting with `:help 'scrolloff'`.

**Add a keymap.** Edit `lua/config/keys.lua`:

```lua
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
```

`"n"` means normal mode. Search `<leader>fk` first to check that the key is free.

**Add a plugin.** Create a file in `lua/plugins/`, for example `autopairs.lua`:

```lua
return { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} }
```

It installs on the next start. To remove a plugin, delete its file and run
`:Lazy clean`.

**Add a language.** For Go, as an example:

1. Install its server: `brew install gopls`, and add that line to the `Brewfile`.
2. Add `"gopls"` to the list in `lua/plugins/lsp.lua`.
3. Highlighting installs itself the first time you open a Go file.

`:help lspconfig-all` lists the name of every server.

**Update.** Run `:Lazy update`, restart, and check that things work. Then commit
`lazy-lock.json`. If highlighting breaks, run `:TSUpdate`.
For the tools, run `brew upgrade`. Keep TypeScript on version 6 for now.

**Roll back plugins.** This returns to the last committed versions:

```sh
cd ~/dotfiles
git restore shared/.config/nvim/lazy-lock.json
nvim "+Lazy restore"
```

If you already committed the bad update, put an older lockfile back first with
`git restore --source=HEAD~1 shared/.config/nvim/lazy-lock.json`.

**Something is broken.** `:checkhealth` looks for problems, `:messages` shows recent
errors, and `nvim --clean` starts without any config. In `:checkhealth`, warnings
about Perl, Ruby, image tools and "setup {disabled}" are for features this config
does not use.

---

## 6. Cheat sheet

```
SURVIVE                          MOVE
Esc      back to normal mode     h j k l     left down up right
i        start typing            w / b       next / previous word
:w       save                    0 / $       line start / end
:q       quit                    gg / G      file top / bottom
:q!      quit, drop changes      Ctrl-d / u  half page down / up
u        undo                    Ctrl-o / i  jump back / forward
Ctrl-r   redo                    /word n N   search, next, previous

EDIT                             SELECT
dd       cut line                v / V       characters / lines
yy       copy line               Space ss    piece of code
p        paste                   Space si    grow
ciw      change word             Space sd    shrink
gcc      comment line            af / if     function / inside
J / K    move selected lines     ac / ic     class / inside
saiw"    add quotes              as          scope
sd"      remove quotes

FIND                             CODE
Space ff  file by name           Ctrl-]      go to definition
Space fg  text in project        Ctrl-t      go back
Space fo  open files             K           show help
Space fc  this config            grn         rename
Space fk  keymaps                grr         where it is used
Space fh  Neovim help            gra         suggested fixes
Space ee  file explorer          ]d / [d     next / previous problem
                                 Space ld    list problems
AUTOCOMPLETE                     Space mp    format file
Tab       accept
Ctrl-n/p  next / previous        GIT
Ctrl-e    close menu             Space lg    lazygit
                                 ]h / [h     next / previous change
```
