# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a **Neovim configuration** using [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager. The configuration focuses on a modern, feature-rich development environment with support for multiple programming languages including Lua, Python, Go, Rust, Typst, Java, and Godot GDScript.

## Key Features

### Language Server Protocol (LSP)
- **Lua**: `lua_ls` (via nvim-lspconfig)
- **Python**: `pyright`
- **Go**: `gopls`
- **Rust**: `rust_analyzer` (with rust-tools for enhanced Rust features)
- **Typst**: `tinymist`
- **Java**: via mason
- **Godot**: GDScript support

LSP tools are managed through [mason.nvim](https://github.com/williamboman/mason.nvim) and automatically installed on first run.

### Code Completion
- **nvim-cmp** with LuaSnip for snippet expansion
- **Copilot.lua** for AI-powered completion with configurable models/providers
- **Cmp-nvim-lsp** for LSP-based suggestions

### File Management
- **Telescope** for fuzzy finding and live grep searching
- **Neo-tree** for filesystem explorer (bound to `<C-n>`)
- **Harpoon** for quick file navigation (see keybindings below)

### UI & Theme
- **Catppuccin** color scheme
- **Lualine** status line
- **Treesitter** for syntax highlighting and indentation

### Development Tools
- **None-ls** for formatting (Stylua, isort, Black)
- **Undotree** for change history (bound to `<leader>u`)
- **nvim-dap** for debugging
- **Rust-tools** for Rust development with DAP integration
- **Typst-preview** for Typst document preview

### Writing & Documentation
- **Quarto** for scientific writing
- **Obsidian** integration (disabled by default)
- **Typst** support for document authoring

### Tmux Integration
- **vim-tmux-navigator** for seamless navigation between tmux panes and Neovim splits

## Architecture

The configuration is organized as follows:

```
nvim/
├── init.lua                 # Entry point; bootstraps lazy.nvim and loads plugins
├── lazy-lock.json          # Locked plugin versions
├── .luarc.json             # Lua language server configuration
└── lua/
    ├── vim-options.lua     # Basic vim options (tab settings, line numbers, etc.)
    └── plugins/
        ├── lsp-config.lua      # Mason + LSP configuration
        ├── completions.lua     # nvim-cmp, LuaSnip
        ├── copilot.lua         # AI completion with configurable models
        ├── telescope.lua       # Telescope with find_files and live_grep
        ├── treesitter.lua      # Treesitter setup
        ├── catppuccin.lua      # Catppuccin theme
        ├── harpoon.lua         # Quick file navigation
        ├── rust.lua            # Rust-tools, DAP, Crates
        ├── typst.lua           # Typst syntax support
        ├── typst-preview.lua   # Typst live preview
        ├── quarto.lua          # Quarto integration
        ├── obsidian.lua        # Obsidian notes (disabled)
        ├── none-ls.lua         # Formatting tools
        ├── neo-tree.lua        # File explorer
        ├── lualine.lua         # Status line
        ├── tmux.lua            # Tmux navigation
        └── undotree.lua        # Undo history
```

## Keybindings

### General
- **Space** (Leader): Primary leader key
- **K**: LSP hover
- **gd**: LSP goto definition
- **<leader>ca**: LSP code action
- **<leader>gf**: LSP format
- **<leader>w**: Toggle prose mode (writing)

### File Operations
- **<C-n>**: Toggle Neo-tree file explorer
- **<leader>ff**: Telescope find files
- **<leader>fg**: Telescope live grep
- **<leader>u**: Toggle Undotree

### Harpoon (Quick File Navigation)
- **<leader>a**: Add current file to Harpoon list
- **<C-e>**: Open Harpoon quick menu
- **<M-q>**: Jump to Harpoon mark 1
- **<M-w>**: Jump to Harpoon mark 2
- **<M-e>**: Jump to Harpoon mark 3
- **<M-r>**: Jump to Harpoon mark 4
- **<C-S-P>**: Previous Harpoon mark
- **<C-S-N>**: Next Harpoon mark

### Tmux Navigation
- **<C-h>**: Move to tmux pane/Neovim split left
- **<C-j>**: Move to tmux pane/Neovim split down
- **<C-k>**: Move to tmux pane/Neovim split up
- **<C-l>**: Move to tmux pane/Neovim split right
- **<C-\\>**: Move to previous tmux pane/Neovim split

### Copilot (AI Completion)
- **<C-y>**: Accept completion
- **<C-;>**: Cycle to next completion
- **<C-,>**: Cycle to previous completion
- **<C-x>**: Dismiss completion



## Development Tasks

### Installing/Updating Plugins
```bash
# Neovim will auto-install plugins on first launch
# To update plugins, from within Neovim:
:PackerSync  # If using packer (not this config)
# Or for lazy.nvim (this config):
:Lazy sync
```

### Installing LSP Servers
LSP servers are automatically installed via mason on first use. To manually install/update:
```bash
# From within Neovim:
:Mason
# or
:MasonInstall <server-name>
```

### Updating Treesitter Parsers
```bash
# From within Neovim:
:TSUpdate
```

### Managing Typst Preview
The typst-preview plugin is loaded automatically when editing `.typ` files. Preview behavior can be customized in the plugin configuration.

## Special Features

### Prose Mode
Toggled with **`<leader>w`**, **`:ProseMode`**, or the legacy **`:ToggleWrap`** (defined in `lua/vim-options.lua`).
It is buffer-local, so only the buffer you toggle it in changes. Turning it on:
- `textwidth = 80` + `colorcolumn = 80` (auto-wraps as you type, with a guide line)
- `spell` on, soft wrapping (`wrap`, `linebreak`, `breakindent`, `showbreak = "↪ "`)
- `number`/`relativenumber` off, `cursorline` on
- `j`/`k` move by display lines so wrapped text behaves like one line
- `formatoptions` gets `tcqj` and loses `l` so `t`/`gq` actually rewrap at 80

Turning it off restores every option the buffer had beforehand (the original values are stored in `vim.b.prose_saved`).

### Godot Integration
If Neovim is opened in a directory containing `project.godot`, it automatically starts a Godot host server at `./godothost` for LSP communication.

### Rust Development
- Rust-tools provides enhanced Rust support
- DAP integration with CodeLLDB for debugging
- Crates plugin for managing Cargo.toml dependencies
- Hover actions and code actions available via rust-tools

### Typst Support
- Typst LSP (tinymist) for language server features
- Live preview via typst-preview plugin
- Syntax highlighting via typst.vim

## Plugin List (lazy-lock.json)

The following plugins are installed (versions locked in lazy-lock.json):
- lazy.nvim (plugin manager)
- catppuccin (theme)
- nvim-cmp, LuaSnip, cmp-nvim-lsp (completion)
- nvim-lspconfig, mason, mason-lspconfig (LSP)
- telescope, telescope-ui-select (file finding)
- nvim-treesitter (syntax highlighting)
- harpoon2 (quick navigation)
- rust-tools, crates.nvim, nvim-dap (Rust development)
- typst.vim, typst-preview (Typst support)
- quarto-nvim, otter (scientific writing)
- none-ls (formatting)
- neo-tree (file explorer)
- lualine (status line)
- vim-tmux-navigator (tmux integration)
- undotree (undo history)
- copilot.lua (AI completion)

- plenary, nui, nvim-web-devicons (dependencies)

## Configuration Notes

- **Tab Settings**: 2 spaces for indentation (expandtab, tabstop=2, shiftwidth=2)
- **Line Numbers**: Enabled with relative numbering
- **Conceal**: Set to level 1 for markdown/typst
- **Mouse**: Disabled for better keyboard workflow
- **Obsidian**: Currently disabled (enabled=false) but configured for ~/Documents/notes

## Working with the Configuration

### Adding New Plugins
1. Create a new file in `lua/plugins/`
2. Follow the lazy.nvim plugin spec format (return { ... })
3. Add plugin to the setup in `init.lua` (already configured to load all plugins)

### Customizing Keybindings
Keybindings are defined within each plugin's config function. Modify the respective file in `lua/plugins/`.

### Adjusting LSP Servers
Edit `lua/plugins/lsp-config.lua` to:
- Add new LSP servers in the ensure_installed list
- Configure server-specific options
- Add keybindings

### Theme Customization
- Catppuccin: Edit `lua/plugins/catppuccin.lua`
- Status line: Edit `lua/plugins/lualine.lua`

## Common Issues

- If LSP features don't work: Check that mason has installed the required servers (`:Mason` in Neovim)
- If Treesitter highlighting is missing: Run `:TSUpdate` to install/update parsers
- If plugins fail to load: Check for errors with `:Lazy` and verify the plugin paths are correct

## Note for AI Assistants

The WebSearch tool is not available in this environment. Do not attempt to use web search functionality when working with this repository. If web content needs to be fetched, use the WebFetch tool instead.
