------------------------------------------------------------
--    カレント行全体に色が着くのが嫌なので、下線だけ引くように設定。
------------------------------------------------------------
--- カレント行ハイライトON

-- enable cursorline
vim.opt.cursorline = true

-- set highlight for CursorLine (for both terminal and GUI)
vim.api.nvim_set_hl(0, "CursorLine", { underline = true, fg = "NONE", bg = "NONE" })

