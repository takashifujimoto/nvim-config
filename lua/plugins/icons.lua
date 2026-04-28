-- lua/plugins/icons.lua
return {
  {
    'nvim-tree/nvim-web-devicons',
    lazy = false, -- 起動時に必ず読み込む
    priority = 1000,
    config = function()
      require('nvim-web-devicons').setup({
        color_icons = true,
        default = true, -- アイコンがない場合のデフォルト表示
      })
    end,
  }
}

