-- ~/.config/nvim/init.lua

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Clone Lazy.nvim if not installed
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end

-- Add Lazy.nvim to runtimepath
vim.opt.rtp:prepend(lazypath)

-- Require and setup Lazy with plugins
require("lazy").setup({

  --{ "folke/which-key.nvim", opts = {} }, -- Show keybinding 

  -- Colorscheme
  {
    "Mofiqul/vscode.nvim",
    lazy = false, -- load at startup
    priority = 1000, -- load before other plugins
  },

  -- LSP
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
  	config = function()
      -- Setup Mason to auto-install LSP servers
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "pyright", "omnisharp" } -- Lua, Python, C#
      })

      local lspconfig = require("lspconfig")
      lspconfig.lua_ls.setup({})   -- Lua
      lspconfig.pyright.setup({})  -- Python
      lspconfig.omnisharp.setup({}) -- C#
    end,
	},
	-- Treesitter
	{
	  "nvim-treesitter/nvim-treesitter",
	  build = ":TSUpdate",
	  event = { "BufReadPost", "BufNewFile" },
	  config = function()
		require("nvim-treesitter.configs").setup({
		  ensure_installed = {
			"lua", "python", "c_sharp", "javascript", "html", "css", "json"
		  },
		  highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		  },
		  indent = {
			enable = true,
		  },
		})
	  end,
	}

})

-- Custom diagnostic signs
vim.diagnostic.config({
  virtual_text = {
    prefix = "▎", -- Could be "●", "■", "▎", "◆"
    spacing = 2,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN]  = "",
      [vim.diagnostic.severity.INFO]  = "",
      [vim.diagnostic.severity.HINT]  = "",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})


-- Basic settings
vim.opt.number = true -- show line numbers
vim.opt.tabstop = 4 -- number of spaces tabs count for
vim.opt.shiftwidth = 4 -- size of an indent
vim.wo.relativenumber = true -- relative line numbers

-- Load colorscheme after setup
vim.cmd.colorscheme("vscode")
