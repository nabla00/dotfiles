local map = vim.keymap.set
local autocmd = vim.api.nvim_create_autocmd

-- Exit terminal mod
map('t', '<Esc>', '<C-\\><C-n><CR>', { noremap = true, silent = true })

-- Telescope bindings
map('n', '<leader>n', function()
  require("telescope.builtin").lsp_definitions()
end, { noremap = true, silent = true} )

map('n', '<leader>f', function() 
  require("telescope.builtin").find_files()
end, { noremap = true, silent = true })

map('n', '<leader>m', function() 
  require("telescope.builtin").man_pages({ sections = { "1" } })
end, { noremap = true, silent = true })

map('n', '<leader>c', function() 
  require("telescope.builtin").commands()
end, { noremap = true, silent = true })

map('n', '<leader>gc', function() 
  require("telescope.builtin").git_commits()
end, { noremap = true, silent = true })

map('n', '<leader>gb', function() 
  require("telescope.builtin").git_branches()
end, { noremap = true, silent = true })

map('n', '<leader>lg', function() 
  require("telescope.builtin").live_grep()
end, { noremap = true, silent = true })

map('n', '<leader>ic', function() 
  require("telescope.builtin").lsp_incoming_calls()
end, { noremap = true, silent = true })

map('n', '<leader>og', function() 
  require("telescope.builtin").lsp_outgoing_calls()
end, { noremap = true, silent = true })


-- Barbar bindings
map('n', '<leader>x', ':BufferClose<CR>', { noremap = true, silent = true })
map('n', '<C-tab>', ':BufferNext<CR>', { noremap = true, silent = true })
map('n', '<C-S-tab>', ':BufferPrevious<CR>', { noremap = true, silent = true })

-- Map 'l' to undo
map('n', 'l', 'u', { noremap = true, desc = "Undo" })
map('n', 'L', 'U', { noremap = true, desc = "Undo" })

-- Remap the hjkl movement to hjuk
map({'n', 'v'}, 'k', 'l', { noremap = true, desc = "Move right" })
map({'n', 'v'}, 'u', 'k', { noremap = true, desc = "Move up" })

-- Move lines up and down using Alt+u (up) and Alt+j (down)
map('n', '<A-u>', ':m .-2<CR>==', { noremap = true, silent = true, desc = "Move line up" })
map('n', '<A-j>', ':m .+1<CR>==', { noremap = true, silent = true, desc = "Move line down" })

map('v', '<A-u>', ":m '<-2<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection up" })
map('v', '<A-j>', ":m '>+1<CR>gv=gv", { noremap = true, silent = true, desc = "Move selection down" })

map('i', '<A-u>', '<Esc>:m .-2<CR>==gi', { noremap = true, silent = true, desc = "Move line up" })
map('i', '<A-j>', '<Esc>:m .+1<CR>==gi', { noremap = true, silent = true, desc = "Move line down" })

-- Toggle comment
map('n', '<C-7>', 'gcc', { remap = true, desc = "Toggle comment" })

map('v', '<C-7>', 'gc', { remap = true, desc = "Toggle comment block" })

map('i', '<C-7>', '<Esc>gccgi', { remap = true, desc = "Toggle comment" })

-- Start treesitter
autocmd('FileType', {
  pattern = { 'c', 'ocaml', 'rust', 'lua' },
  callback = function() vim.treesitter.start() end,
})

-- Start telescope when doing nvim <directory_name>
autocmd("VimEnter", {
  callback = function()
    local arg = vim.fn.argv(0)
    if arg and vim.fn.isdirectory(arg) == 1 then
      vim.cmd("cd " .. arg)
      vim.cmd("bwipeout")  -- remove the directory buffer
      require("telescope.builtin").find_files()
    end
  end,
})

