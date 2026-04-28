

return {
  -- メインのカラースキーム（設定付き）
  {
    'ishan9299/nvim-solarized-lua',
    lazy = false,    -- 起動時に読み込む
    priority = 1000, -- 他のプラグインより先に読み込む
    config = function()
      vim.cmd("colorscheme solarized")
    end
  },

  -- その他のカラースキーム（インストールのみ）
  'folke/tokyonight.nvim',
  'scottmckendry/cyberdream.nvim',
  'kyazdani42/blue-moon',
  'dterei/VimCobaltColourScheme',
  'bdesham/biogoo',
  'wolverian/minimal',
  'iissnan/tangoX',
}

