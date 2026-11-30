-- Options first (mapleader must be set before plugins)
require("config.options")

-- Install and load plugins via vim.pack
require("packages")

-- Plugin setup
require("config.lsp")
require("config.treesitter")
require("config.completion")
require("config.ui")
require("config.obsidian")
require("config.sidekick")

-- Keymaps and autocmds last
require("config.keymaps")
require("config.autocmds")

-- Machine-specific settings stay outside the shared configuration.
local local_config = vim.fn.stdpath("config") .. "/init.lua.local"
if vim.fn.filereadable(local_config) == 1 then
  dofile(local_config)
end
