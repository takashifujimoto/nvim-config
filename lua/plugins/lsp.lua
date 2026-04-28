return {
  -- 1. LSP Support
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },




    config = function()
      -- Mason のセットアップは従来通り
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "ts_ls" },
      })

      -- 補完のための能力（capabilities）を取得
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- 【新機能】vim.lsp.config を使った設定
      -- これにより require('lspconfig') の警告が完全に消えます
      vim.lsp.config("*", { capabilities = capabilities })

      -- 各サーバーの有効化（enable）
      vim.lsp.enable("pyright")
      vim.lsp.enable("ts_ls")
    end,

  },

  -- 2. Autocompletion
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }),
      })
    end,
  },

  -- 3. Syntax Highlighting (Treesitter)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false, 
    config = function()
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup({
          ensure_installed = { "python", "javascript", "typescript", "lua", "vim", "vimdoc", "query" },
          highlight = { enable = true },
        })
      end
    end,
  },
}

