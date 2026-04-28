return {
--  'ap/vim-css-color',
  'hail2u/vim-css3-syntax',
  'tpope/vim-commentary',
   

    -- nvim-colorizer.lua を追加
  {
    'norcalli/nvim-colorizer.lua',
    config = function()
      require('colorizer').setup({
        -- 対象とするファイルタイプを指定
        'html', 'css', 'javascript', 'typescript', 'javascriptreact', 'typescriptreact',
        -- 詳細オプション
        css = { rgb_fn = true; }, -- rgb() や hsl() 関数を有効化
      })
    end
  },


   {
    'windwp/nvim-ts-autotag', -- MUST HAVE **nvim-treesitter** to use this plugin
    opts = {
      -- 基本的な設定が必要な場合はここに記述（空でもデフォルトで動作します）
      opts = {
        enable_close = true,          -- タグを自動で閉じる
        enable_rename = true,         -- 開始タグ変更時に閉じタグも変更
        enable_close_on_slash = true -- / を打った時の挙動
      },
    },
  },


  {
    'mattn/emmet-vim',
    -- 壊れた Lua ファイルが入る前の安定したバージョンを指定
    commit = "def5d57", 
    ft = { 'html', 'css', 'javascriptreact', 'typescriptreact' },
    init = function()
      -- リーダーキーを Ctrl-e に固定
      vim.g.user_emmet_leader_key = '<C-y>'
    end,
    config = function()
      vim.g.user_emmet_mode = 'inv'
      vim.g.user_emmet_install_global = 1
        -- 2. <C-y><C-y> で展開（expand）を実行するカスタムマッピング
      -- 本来は <C-y>, ですが、これを <C-y><C-y> に上書きします
      vim.api.nvim_set_keymap('i', '<C-y><C-y>', '<plug>(emmet-expand-abbr)', { silent = true })
    end
  }
}

