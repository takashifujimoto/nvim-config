return {
  -- アイコンの設定
  {
    'nvim-tree/nvim-web-devicons',
    lazy = true, -- 必要になるまで読み込まない
    opts = {
      default = true,
    },
  },

  -- nvim-tree の設定
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = { "NvimTreeToggle", "NvimTreeFocus" }, -- コマンド実行時に読み込む
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "NvimTree" }, -- キー入力で起動
    },
    config = function()
      require('nvim-tree').setup({
        renderer = {
          indent_markers = { enable = false },
          indent_width = 2,
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,
            }
          }
        },
      })
    end,
  }
}

