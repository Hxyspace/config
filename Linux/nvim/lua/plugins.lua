local fn = vim.fn
local uv = vim.uv or vim.loop
local lazypath = fn.stdpath("data") .. "/lazy/lazy.nvim"
local lazycommit = "306a0552"

if not uv.fs_stat(lazypath) then
  fn.mkdir(fn.fnamemodify(lazypath, ":h"), "p")
  local staging = assert(uv.fs_mkdtemp(lazypath .. ".XXXXXX"))
  local out = fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--no-checkout",
    "https://github.com/folke/lazy.nvim.git",
    staging,
  })
  if vim.v.shell_error == 0 then
    out = fn.system({ "git", "-C", staging, "checkout", "--detach", lazycommit })
  end

  local failure
  if vim.v.shell_error ~= 0 then
    failure = out
  else
    local renamed, err = uv.fs_rename(staging, lazypath)
    if not renamed and not uv.fs_stat(lazypath) then
      failure = err
    end
  end

  if uv.fs_stat(staging) then
    fn.delete(staging, "rf")
  end
  if failure then
    vim.api.nvim_echo({
      { "Failed to install lazy.nvim:\n", "ErrorMsg" },
      { failure, "WarningMsg" },
    }, true, {})
    error("lazy.nvim bootstrap failed")
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "folke/lazy.nvim", commit = lazycommit },
  {
    "ellisonleao/gruvbox.nvim",
    commit = "334d5fd4",
    priority = 1000,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    commit = "384f304c",
    priority = 1000,
    build = ":CatppuccinCompile",
  },
  { "kyazdani42/nvim-web-devicons", commit = "d7462543" },
  {
    "kyazdani42/nvim-tree.lua",
    commit = "b3772ade",
    dependencies = { "nvim-web-devicons" },
    config = function()
      require("user.conf.nvim-tree")
    end,
  },
  {
    "akinsho/bufferline.nvim",
    commit = "655133c3",
    dependencies = { "nvim-web-devicons" },
    config = function()
      require("user.conf.bufferline").setup()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    commit = "47f91c41",
    dependencies = { "nvim-web-devicons" },
    config = function()
      require("user.conf.lualine").setup()
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    commit = "2f5d4c3f",
    build = ":TSUpdate",
    config = function()
      require("user.conf.treesitter")
    end,
  },
  {
    "neovim/nvim-lspconfig",
    commit = "4d0724be",
    dependencies = {
      {
        "williamboman/mason.nvim",
        commit = "44d1e90e",
        build = ":MasonUpdate",
      },
      {
        "williamboman/mason-lspconfig.nvim",
        commit = "a676ab72",
        dependencies = { "mason.nvim" },
      },
      { "ray-x/lsp_signature.nvim", commit = "af7e4074" },
      {
        "SmiteshP/nvim-navic",
        commit = "f5eba192",
        config = function()
          require("lsp.navic").enable()
        end,
      },
      {
        "hrsh7th/nvim-cmp",
        commit = "da88697d",
        dependencies = {
          { "hrsh7th/cmp-buffer", commit = "b74fab36" },
          { "hrsh7th/cmp-path", commit = "c6424870" },
          { "hrsh7th/cmp-cmdline", commit = "d126061b" },
          { "hrsh7th/cmp-nvim-lsp", commit = "cbc7b02b" },
          { "L3MON4D3/LuaSnip", commit = "dae4f5aa" },
          { "saadparwaiz1/cmp_luasnip", commit = "98d9cb5c" },
          { "hrsh7th/cmp-calc", commit = "5947b412" },
          {
            "windwp/nvim-autopairs",
            commit = "59bce2ee",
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
    commit = "a9d8fb72",
    dependencies = { "nvim-web-devicons" },
    config = function()
      require("user.conf.alpha-nvim")
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    commit = "7c4faa35",
    config = function()
      require("user.conf.gitsigns")
    end,
  },
  {
    "hedyhli/outline.nvim",
    commit = "ead1820d",
    config = function()
      require("user.conf.outline")
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    commit = "5255aa27",
    dependencies = {
      { "nvim-lua/plenary.nvim", commit = "b9fd5226" },
      { "nvim-telescope/telescope-ui-select.nvim", commit = "6e51d7da" },
      {
        "natecraddock/workspaces.nvim",
        commit = "55a1eb6f",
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
    commit = "9a88eae8",
    config = function()
      require("user.conf.toggleterm")
    end,
  },
  {
    url = "https://codeberg.org/andyg/leap.nvim",
    name = "leap.nvim",
    commit = "774c452d",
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
