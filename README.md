# 💤 lazy-vim-configs

**lazy-vim-configs** is a personal Neovim configuration built on top of [LazyVim](https://www.lazyvim.org/), extended with a custom AI engine, multi-language LSP setup, and a hand-rolled plugin/function layer in Lua.

## Preview

![Preview](lua/docs/screenshots/preview_1.png)

## Key Features

* **hydra:** [hydra.nvim](https://github.com/robertmon-dev/hydra.nvim) (`lua/plugins/hydra.lua`) — hydra sessions in Neovim; AI commit messages come from hydra-ai through `:Hydra commit`.
* **AI-Assisted Git Commits:** `<leader>gc` = `:Hydra commit` (hydra-ai), `<leader>gcc` = CodeCompanion (`lua/functions/git/git_ai_commit.lua`).
* **AI Chat & Agent:** [codecompanion.nvim](https://github.com/olimorris/codecompanion.nvim) wired to the Anthropic adapter for chat, inline, and agent strategies (`lua/plugins/codecompanion.lua`, `lua/functions/codecompanion_actions.lua`).
* **Multi-Language LSP:** Per-language setup under `lua/lsp/` for C/C++ (clangd), Go, Java, Lua, Markdown, Python, Ruby, Rust, and TypeScript.
* **LazyVim Extras:** TypeScript, Go, Java, Python, Ruby, SQL, Tailwind, YAML/TOML/JSON, Markdown, Prettier formatting, and VS Code keybinding compatibility (`lazyvim.json`).
* **Custom Functions:** Dashboard, logger, search, window/pin dialogs, Rust actions, and Git helpers (`lua/functions/`).
* **Curated Plugins:** Flash motion, Neo-tree, Fugitive, tmux-navigator, Conform formatting, Commitlint, Carbon, direnv, and a custom colorscheme/palette (`lua/plugins/`).

## Installation

### Requirements
* [Neovim](https://neovim.io/) (0.9+)
* `git`, a [Nerd Font](https://www.nerdfonts.com/) for icons
* API key(s) for the AI engine (Anthropic, and/or OpenAI/Gemini) if you want AI features

### Build and Installation

```bash
git clone https://github.com/Moniev/lazy-vim-configs.git ~/.config/nvim

nvim
```

On first launch, `init.lua` bootstraps [lazy.nvim](https://github.com/folke/lazy.nvim) and installs all plugins automatically.

## Configuration

### AI Configuration
AI commit messages are produced by hydra-ai. Configure it with `hydra ai install`; provider API keys are imported into the systemd `--user` environment. See the [hydra](https://github.com/robertmon-dev/hydra) repo for details.

## Project Structure

```text
├── init.lua                  # bootstraps lazy.nvim, loads config.lazy
├── lazyvim.json               # enabled LazyVim extras
└── lua/
    ├── config/                 # options, keymaps, autocmds, lazy.nvim setup, palette
    ├── functions/
    │   ├── ai/                  # prompts.lua
    │   ├── git/                  # git.lua, git_ai_commit.lua
    │   └── windows/                # dialog.lua, pin.lua
    ├── lsp/                       # per-language LSP configs
    └── plugins/                    # plugin specs (codecompanion, flash, fugitive, ...)
```

## Development and Testing

* **Check plugin/LSP health:** `:Lazy` and `:checkhealth` inside Neovim
* **Inspect hydra:** `:checkhealth hydra` and the bridge log at `$XDG_STATE_HOME/hydra/nvim-bridge.log`
* **Reload config after changes:** `:source %` on the edited file, or restart Neovim
