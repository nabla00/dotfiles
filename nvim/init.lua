vim.lsp.log.set_level("debug")

require("config.pack")
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.completion")

require("lsp")

require("plugins.autopairs")
require("plugins.dashboard")
require("plugins.treesitter")
require("plugins.barbar")
require("plugins.telescope")
require("plugins.web-devicons")
require("plugins.lualine")

