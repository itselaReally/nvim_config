# Neovim – Batch 1

This patch updates only the files listed below. It does not replace the full config or touch lazy.lua.

## Files changed
- lua/config/options.lua
- lua/config/keybinds.lua
- lua/plugins/snacks.lua
- lua/plugins/oil.lua
- lua/plugins/ruby.lua
- lua/plugins/lsp/lspconfig.lua
- lua/plugins/lsp/mason.lua
- lua/plugins/treesitter.lua
- lua/plugins/formatting.lua
- lua/plugins/linting.lua
- lua/plugins/nvim-cmp.lua
- lua/plugins/notify_noice.lua
- lua/plugins/oneliners.lua
- lua/plugins/telescope.lua
- lua/plugins/harpoon.lua
- lua/plugins/toogleterminal.lua
- lua/plugins/scrollbar.lua
- lua/plugins/smear_cursor.lua
- lua/plugins/navic.lua
- lua/plugins/rust.lua
- lua/plugins/debug.lua
- lua/plugins/nvim-neotest.lua
- lua/plugins/session.lua
- lua/plugins/mini.lua

## Main changes
- Diagnostics now have one owner; no automatic floating diagnostic window on every CursorHold.
- Resolve overlapping mappings for image paste, floating-window close, executable bit, Ruby/Rails, and LSP restart.
- Keep dashboard-nvim, nvim-notify, and Snacks input as the single owner for each corresponding UI role.
- Keep NvimTree as directory handler; Oil remains available through `-` without hijacking directory opening.
- Avoid starting rust-analyzer twice: rustaceanvim manages Rust LSP, while Mason installation is still retained.
- Fix Ruby LSP filetype handling (`eruby`) by relying on upstream filetypes.
- Update Treesitter to the current main-branch API; it is loaded at startup because the current plugin does not support lazy-loading. Textobjects are configured through their separate API.
- Fix Conform's Python formatter IDs and add matching tool names to Mason installation.
- Avoid linting immediately on every buffer switch.
- Remove statusline mutation from nvim-cmp because Lualine owns the statusline.
- Load Telescope on demand instead of at startup; retain its pickers and make its optional extensions fail-safe.
- Avoid loading unused Mini bundle copies and defer secondary modules/utilities.
- Remove a DAP/CMP F12 collision, install the codelldb adapter, and make terminal Escape leave terminal-input mode rather than close the terminal.
- Set vim.notify after nvim-notify is loaded.

## One-time action after replacing

The current Treesitter main branch requires Neovim 0.12+, `tree-sitter` CLI 0.26.1+, `tar`, `curl`, and a C compiler. On macOS, install the CLI with `brew install tree-sitter-cli` if `tree-sitter --version` is not available.

Run inside Neovim in this order:

```vim
:Lazy sync
:MasonToolsInstall
:TSInstall bash c cpp css embedded_template go html javascript json lua markdown python ruby rust solidity toml tsx typescript vim vimdoc yaml
```

The Treesitter `incremental_selection` option from the old API was removed upstream. The `af`, `if`, `ac`, and `ic` textobjects are retained with the new API.
