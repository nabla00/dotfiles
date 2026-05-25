require("config.lazy")
require("options")
require("keymaps")

-- Color scheme 
vim.cmd 'colorscheme catppuccin-mocha '

-- Making diagnostic from lsp better
vim.o.updatetime = 100
vim.diagnostic.config({ virtual_text = false })
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("float_diagnostic", { clear = true }),
  callback = function ()
    vim.diagnostic.open_float(nil, {focus=false})
  end
})

