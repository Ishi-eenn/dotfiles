local function set_transparent_hl()
  vim.api.nvim_set_hl(0, "LineNr", { fg = "#a0a9cb", bg = "NONE" })
  vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#e0af68", bg = "NONE", bold = true })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
  -- 素のポップアップメニュー(Pmenu)の選択項目。
  -- ※ : のコマンドライン補完は blink.cmp が描画するため
  --    そちらは transparent.lua の clear_prefix("BlinkCmp") 側で対応。
  -- 背景は透過しつつ、fg が無いと選択が見えなくなるので
  -- アクセント色+太字で選択中を示す。
  vim.api.nvim_set_hl(0, "PmenuSel", { fg = "#e0af68", bg = "NONE", bold = true })
  vim.api.nvim_set_hl(0, "WildMenu", { fg = "#e0af68", bg = "NONE", bold = true })
end

-- 以降の :colorscheme 変更に追従する。schedule で他の同期ハンドラの後に勝たせる。
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.schedule(set_transparent_hl)
  end,
})

-- LazyVim は config.autocmds を VeryLazy(起動後)に読むため、
-- 起動時の ColorScheme/VimEnter を取りこぼす。よって登録時に一度即時適用する。
set_transparent_hl()

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "netrw" },
  callback = function()
    -- netrw系のウィンドウ背景を消す
    vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    -- Markdown は行末スペースに意味があることがあるので、不要ならこの行は消してOK
    if vim.bo.filetype == "markdown" then
      return
    end

    -- カーソル位置・検索レジスタを維持してトリム
    local view = vim.fn.winsaveview()
    local search = vim.fn.getreg("/")

    vim.cmd([[silent! %s/\s\+$//e]])

    vim.fn.setreg("/", search)
    vim.fn.winrestview(view)
  end,
})
