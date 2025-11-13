# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal Neovim configuration using lazy.nvim as the plugin manager. The configuration is structured with a modular plugin system where each plugin has its own configuration file in `lua/plugins/`.

## Architecture

### Plugin Management
- **Package Manager**: lazy.nvim, bootstrapped in `lua/config/lazy.lua`
- **Plugin Location**: Individual plugin configs in `lua/plugins/` (auto-imported by lazy.nvim)
- **Plugin Pattern**: Each plugin returns a lazy.nvim spec table with dependencies, config functions, and keymaps

### Key Integration Points

#### LSP and Completion Stack
The LSP and completion setup involves multiple interdependent plugins:
- `lsp-zero.lua`: Primary LSP configuration wrapper that orchestrates LSP setup
- `nvim-cmp.lua`: Completion engine configuration (overrides lsp-zero's default completion setup)
- `copilot.lua`: GitHub Copilot integration with manual trigger (Alt+L)
- Integration logic: nvim-cmp and Copilot coordinate through event handlers to prevent conflicts - when cmp menu opens, Copilot suggestions hide

**Important**: The completion behavior is that Enter key only confirms explicitly selected items, not auto-selected ones. Tab cycles through cmp completions or accepts Copilot suggestions when visible.

#### Copilot Behavior
- Auto-trigger is disabled (`auto_trigger = false`)
- Alt+L triggers/accepts suggestions
- Alt+] and Alt+[ cycle through suggestions
- Tab key accepts Copilot suggestions when visible (handled in nvim-cmp config)
- Only enabled for Python, TypeScript, and TypeScriptReact files

#### LSP Keybindings (defined in lsp-zero.lua on_attach)
- `gD`: Go to definition
- `<leader>gv`: Open definition in vertical split
- `<leader>gs`: Open definition in horizontal split
- `<leader>ff`: Force format current buffer
- `<leader>ca`: Code actions (normal and visual mode)
- `gl`: Show line diagnostics in float
- Auto-format on save is enabled globally

### Node.js Configuration
- Hard-coded Node path in init.lua: `~/.nvm/versions/node/v18.12.1/bin`
- This path is prepended to $PATH for Mason and other tools
- If Node-related tools fail, check this version matches installed Node

### Key Leader Key
- Leader key is comma (`,`)

### Color Scheme
- Currently using "gruvbox" (set at bottom of init.lua)
- Alternative schemes commented out: gruvbox-material, kanagawa

## Working with Plugins

### Adding a New Plugin
1. Create a new file in `lua/plugins/<plugin-name>.lua`
2. Return a lazy.nvim spec table with at minimum:
   ```lua
   return {
     "author/plugin-name",
     config = function()
       -- Plugin setup
     end
   }
   ```
3. Lazy.nvim will automatically detect and load it on next restart

### Modifying Existing Plugins
- Each plugin file is self-contained
- Look for the `config` function for setup logic
- Look for `keys` table for lazy-loaded keymap definitions
- Look for `opts` table for simple configurations
- Some plugins use `lazy = false` to load immediately

### Plugin Dependencies
When modifying plugins with dependencies (like lsp-zero), be aware:
- lsp-zero depends on mason, mason-lspconfig, nvim-lspconfig
- nvim-cmp has multiple source dependencies (cmp-nvim-lsp, cmp-buffer, etc.)
- Telescope requires plenary.nvim and telescope-fzf-native

## Common Modifications

### Changing LSP Servers
1. Edit `lua/plugins/mason.lua` to add servers to `ensure_installed`
2. LSP servers are auto-configured by lsp-zero
3. For custom server config, add to lsp-zero's `lsp.setup()` or use `require('lspconfig').servername.setup{}`

### Adjusting Completion Behavior
- Completion sources are configured in BOTH lsp-zero.lua and nvim-cmp.lua
- nvim-cmp.lua takes precedence as it loads after lsp-zero
- To change completion behavior, edit the `mapping` table in nvim-cmp.lua

## Diagnostic Configuration
- Virtual text is disabled globally: `vim.diagnostic.config { virtual_text = false }`
- Diagnostics appear in sign column and via `gl` keymap
- Configured in lsp-zero.lua after lsp.setup()

## File Navigation
- Telescope: `;` for file finding (find_files)
- Neogit: `<leader>ng` opens Neogit interface
- MiniFiles: `<leader>fE` opens file explorer

## Special Considerations

### Mason Tool Versions
Some tools in mason.lua have pinned versions (black@22.12.0, isort@5.13.2) - likely for compatibility reasons with specific projects.
