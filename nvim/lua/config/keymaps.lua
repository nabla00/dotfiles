vim.g.mapleader = " "
local map = vim.keymap.set

-- Exit terminal mod
map("t", "<Esc>", "<C-\\><C-n><CR>", { noremap = true, silent = true })

-- Telescope bindings
map("n", "<leader>v", function()
  require("telescope.builtin").lsp_definitions()
end, { noremap = true, silent = true} )

map("n", "<leader>f", function() 
  require("telescope.builtin").find_files()
end, { noremap = true, silent = true })

map("n", "<leader>g", function() 
  require("telescope.builtin").live_grep()
end, { noremap = true, silent = true })

map("n", "<leader>r", function()
  require("telescope.builtin").grep_string()
end, { noremap = true, silent = true })

map("n", "<leader>lr", function() 
  require("telescope.builtin").lsp_references()
end, { noremap = true, silent = true })

map("n", "<leader>t", function() 
  vim.lsp.buf.hover()
end, { noremap = true, silent = true })

-- Barbar bindings
map("n", "<leader>c", ":BufferClose<CR>", { noremap = true, silent = true })
map("n", "<C-tab>", ":BufferNext<CR>", { noremap = true, silent = true })
map("n", "<C-S-tab>", ":BufferPrevious<CR>", { noremap = true, silent = true })

-- Map "l" to undo
map("n", "l", "u", { noremap = true, desc = "Undo" })
map("n", "L", "U", { noremap = true, desc = "Undo" })

-- Remap the hjkl movement to hjuk
map({"n", "v"}, "k", "l", { noremap = true, desc = "Move right" })
map({"n", "v"}, "u", "k", { noremap = true, desc = "Move up" })

-- Move lines up and down using Alt+u (up) and Alt+j (down)
map("n", "<A-u>", ":m .-2<CR>==", { noremap = true, silent = true, desc = "Move line up" })
map("n", "<A-j>", ":m .+1<CR>==", { noremap = true, silent = true, desc = "Move line down" })

map("v", "<A-u>", ":m '<-2<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection down" })

map("i", "<A-u>", "<Esc>:m .-2<CR>==gi", { noremap = true, silent = true, desc = "Move line up" })
map("i", "<A-j>", "<Esc>:m .+1<CR>==gi", { noremap = true, silent = true, desc = "Move line down" })

-- Toggle comment
map("n", "<C-7>", "gcc", { remap = true, desc = "Toggle comment" })

map("v", "<C-7>", "gc", { remap = true, desc = "Toggle comment block" })

map("i", "<C-7>", "<Esc>gccgi", { remap = true, desc = "Toggle comment" })

-- Completion popup keymaps
map("i", "<C-space>", function()
  vim.lsp.completion.get()
end, { desc = "Trigger completion manually" })

map("i", "<C-e>", function()
  if vim.fn.pumvisible() == 1 then
    return vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-e>", true, false, true), "n", false)
  end
end, { desc = "Close completion" })

map({ "i", "s" }, "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>"
  end
  return "<Tab>"
end, { expr = true })

map({ "i", "s" }, "<S-Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-p>"
  end
  return "<S-Tab>"
end, { expr = true })

map("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info().selected ~= -1 then
    return "<C-y>"
  end
  return "<CR>"
end, { expr = true })

