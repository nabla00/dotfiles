return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    -- v1 API: options are set directly via vim.g, not require(...).setup()
    vim.g.nvim_treesitter = {
      ensure_installed = { 'rust', 'ocaml', 'c', 'lua', 'vim', 'vimdoc', 'query' },
      auto_install = true,
      highlight = { enable = true },
    }
  end,
}

