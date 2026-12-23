# Dotfiles

Config for Neovim, Ghostty, zsh and fish. [GNU Stow](https://www.gnu.org/software/stow/)
links the files in `shared/` into your home folder.

## Setup (macOS)

1. Install Apple's command line tools, which include git, a C compiler and clangd:
   `xcode-select --install`
2. Install [Homebrew](https://brew.sh).
3. Clone this repo and install the tools:

   ```sh
   git clone https://github.com/pradesh-m/dotfiles ~/dotfiles
   cd ~/dotfiles
   brew bundle
   npm install -g typescript@6 typescript-language-server
   ```

   TypeScript must stay on version 6: the JavaScript language server does not
   support version 7 yet.
4. Move any existing `~/.config/nvim`, `~/.config/ghostty` or
   `~/.config/fish/config.fish` out of the way.
5. Link the config:

   ```sh
   mkdir -p ~/.config/fish   # keeps fish's own files out of this repo
   stow -n -v shared         # dry run: shows what would be linked
   stow shared
   ```
6. Load the shell aliases (such as `vim` for `nvim`) from your own `~/.zshrc`:

   ```sh
   echo 'source ~/.config/zsh/aliases.zsh' >> ~/.zshrc
   ```

   `~/.zshrc` itself is not in this repo, so private settings can stay there.
7. Open a new terminal and run `nvim`. Plugins install on the first start. Restart it once they finish,
   then run `:checkhealth`.

## Layout

```
Brewfile                   tools to install
docs/neovim-guide.md       how to use this Neovim setup
shared/.config/fish/       fish shell
shared/.config/zsh/        zsh aliases
shared/.config/ghostty/    Ghostty terminal
shared/.config/nvim/
  init.lua                 loads everything below
  lua/config/              options, keymaps, autocommands, plugin manager
  lua/plugins/             one file per topic
```
