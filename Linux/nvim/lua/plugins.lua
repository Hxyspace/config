local fn = vim.fn
local lazypath = fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    error("lazy.nvim bootstrap failed")
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    build = ":CatppuccinCompile",
  },
  "kyazdani42/nvim-web-devicons",
  {
    "kyazdani42/nvim-tree.lua",
    dependencies = { "kyazdani42/nvim-web-devicons" },
    config = function()
      require("user.conf.nvim-tree")
    end,
  },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "kyazdani42/nvim-web-devicons" },
    config = function()
      require("user.conf.bufferline").setup()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "kyazdani42/nvim-web-devicons" },
    config = function()
      require("user.conf.lualine").setup()
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("user.conf.treesitter")
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
      },
      {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
      },
      "ray-x/lsp_signature.nvim",
      {
        "SmiteshP/nvim-navic",
        config = function()
          require("lsp.navic").enable()
        end,
      },
      {
        "hrsh7th/nvim-cmp",
        dependencies = {
          "hrsh7th/cmp-buffer",
          "hrsh7th/cmp-path",
          "hrsh7th/cmp-cmdline",
          "hrsh7th/cmp-nvim-lsp",
          "L3MON4D3/LuaSnip",
          "saadparwaiz1/cmp_luasnip",
          "hrsh7th/cmp-calc",
          {
            "windwp/nvim-autopairs",
            config = function()
              require("nvim-autopairs").setup()
            end,
          },
        },
        config = function()
          require("lsp.cmp")
        end,
      },
    },
    config = function()
      require("lsp.mason").setup()
      require("lsp.lspconfig").setup()
    end,
  },
  {
    "goolord/alpha-nvim",
    dependencies = { "kyazdani42/nvim-web-devicons" },
    config = function()
      require("user.conf.alpha-nvim")
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("user.conf.gitsigns")
    end,
  },
  {
    "hedyhli/outline.nvim",
    config = function()
      require("user.conf.outline")
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
      {
        "natecraddock/workspaces.nvim",
        config = function()
          require("user.conf.workspaces")
        end,
      },
    },
    config = function()
      require("user.conf.telescope")
    end,
  },
  {
    "akinsho/toggleterm.nvim",
    config = function()
      require("user.conf.toggleterm")
    end,
  },
  {
    url = "https://codeberg.org/andyg/leap.nvim",
    name = "leap.nvim",
    config = function()
      vim.keymap.set({ "n", "x", "o" }, "<leader>/", "<Plug>(leap-forward-to)")
      vim.keymap.set({ "n", "x", "o" }, "<leader>?", "<Plug>(leap-backward-to)")
    end,
  },
}, {
  defaults = {
    lazy = false,
  },
  install = {
    missing = false,
    colorscheme = { "gruvbox", "catppuccin" },
  },
  git = {
    -- url_format = "git@github.com:%s.git",
  },
})
