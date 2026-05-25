local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("clangd", {
  capabilities = capabilities,
  filetypes = { "c", "cpp" }
})

vim.lsp.config("rust-analyzer", {
  capabilities = capabilities,
  filetypes = { "rust" }
})

vim.lsp.config("ocamllsp", {
  capabilities = capabilities,
  filetypes = { "ocaml" }
})

vim.lsp.enable("clangd")
vim.lsp.enable("rust-analyzer")
vim.lsp.enable("ocamllsp")



