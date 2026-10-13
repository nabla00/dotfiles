local autocmd = vim.api.nvim_create_autocmd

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

autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("float_diagnostic", { clear = true }),
  callback = function()
    -- Don't open diagnostic float if a floating window is already visible
    local has_float = false
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_config(win).relative ~= "" then
        has_float = true
        break
      end
    end
    
    if not has_float then
      vim.diagnostic.open_float(nil, { focus = false })
    end
  end
})

