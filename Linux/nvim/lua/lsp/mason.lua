local M = {}

M.setup = function()
  require("mason").setup({
    PATH = "prepend",
  })

  require("mason-lspconfig").setup({
    ensure_installed = { "clangd", "cmake", "jsonls", "rust_analyzer" },
  })
end

return M
