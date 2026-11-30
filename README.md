# Neovim configuration

This configuration uses Neovim 0.12+ and the built-in `vim.pack` plugin manager.

Install the external tools on macOS before starting Neovim:

```sh
brew install rust tree-sitter-cli stylua luacheck
```

These dependencies are also included in the repository's Brewfile. `tree-sitter`
is the runtime library; parser installation needs the separate `tree-sitter-cli`
formula. Rust provides Cargo for Blink's native fuzzy matcher.

On startup, plugins and missing Tree-sitter parsers install automatically, and
Blink's matcher builds if Cargo is available and the native library is missing.
The first run requires internet access; allow parser installation to finish.
If parsers are missing and `tree-sitter` is unavailable, startup reports how to
install the CLI. Restart Neovim afterward to install the missing parsers.
Mason installs the Lua language server. Lua formatting uses StyLua and linting
uses Luacheck.

Sidekick provides AI CLI tools. Its Copilot next-edit suggestions require a
separately configured Copilot LSP server; the health check reports an error when
that server is absent. Missing optional AI CLIs also appear as warnings; install
only the clients you use.

Run `:checkhealth nvim-treesitter blink.cmp conform vim.lsp` to verify the setup.

Put machine-specific settings in `~/.config/nvim/init.lua.local`. This optional
Lua file runs after the shared configuration and is ignored by Git.
