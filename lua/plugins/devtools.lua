return {
  -- 1. Formatting and Linting (none-ls)
  {
    "nvimtools/none-ls.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local null_ls = require("null-ls")
      null_ls.setup({
        sources = {
          null_ls.builtins.formatting.prettier,
          null_ls.builtins.formatting.black,
        },
      })
    end,
  },


  -- 2. Debugging
  { 
    "mfussenegger/nvim-dap",
    lazy = true 
  },


    -- ultimate-autopair.nvim (括弧・引用符用)
  {
    'altermo/ultimate-autopair.nvim',
    event = { 'InsertEnter', 'CmdlineEnter' }, -- 挿入モードに入った時に読み込む
    branch = 'v0.6', -- 推奨されている安定版ブランチ
    opts = {
      -- ここに詳細設定を書けますが、空でも高機能に動作します
    },
  },


}

