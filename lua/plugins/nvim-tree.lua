return {
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    -- lazy = false を追加して、起動時にこのプラグインを準備させる
    lazy = false, 
    config = function()
      require('nvim-tree').setup({
        -- 既存の設定...
        hijack_netrw = true,
        update_focused_file = {
          enable = true,
        },
        renderer = {
          indent_markers = { enable = false },
          indent_width = 2,
          icons = {
            show = {
              file = true,
              folder = true,
              glyph = true,
              folder_arrow = true,
              git = true,
            }
          }
        },
      })
      
      -- ディレクトリを指定して起動した場合に自動で開くスクリプト（お好みで）
      local function open_nvim_tree(data)
        local is_directory = vim.fn.isdirectory(data.file) == 1
        if not is_directory then return end
        require("nvim-tree.api").tree.open()
      end
      vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })
    end,
  }
}

