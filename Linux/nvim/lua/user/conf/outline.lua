require("outline").setup {
  outline_items = {
    show_symbol_details = false
  }
}

local function highlight()
    local focusedSymbol_hl = vim.api.nvim_get_hl_by_name('OutlineCurrent', true)
    vim.api.nvim_set_hl(0, "OutlineCurrent", { fg = focusedSymbol_hl.foreground })
end

highlight()
