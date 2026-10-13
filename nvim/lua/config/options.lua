vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = "↪ "

vim.cmd.colorscheme("catppuccin-mocha")

vim.lsp.log.set_level(vim.lsp.log_levels.ERROR)

vim.o.completeopt = "menu,menuone,noinsert,popup,fuzzy"
vim.o.winborder = "rounded"
vim.api.nvim_set_hl(0, "Pmenu", { bg = "#1e1e2e" })
vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#45475a" })

vim.o.laststatus = 3
vim.o.showmode = false
vim.o.clipboard = "unnamedplus"
vim.o.cursorline = true
vim.o.cursorlineopt = "number"

-- Indenting
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.smartindent = true
vim.o.tabstop = 2
vim.o.softtabstop = 2

vim.opt.fillchars = { eob = " " }
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.mouse = "a"

-- Numbers
vim.o.number = true
vim.o.numberwidth = 2
vim.o.ruler = false 

vim.o.signcolumn = "yes"
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.timeoutlen = 400
vim.o.undofile = true

-- Interval for writing swap file to disk, also used by gitsigns
vim.o.updatetime = 200

-- Better diagnostic
vim.diagnostic.config({ virtual_text = false })

-- Go to previous/next line with h,l,left arrow and right arrow
-- When cursor reaches end/beginning of line
vim.opt.whichwrap:append "<>[]hl"
vim.opt.termguicolors = true


