return {
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = {
          -- タブ(標準)
          "TabLine",
          "TabLineSel",
          "TabLineFill",

          -- bufferline系
          "BufferLineFill",
          "BufferLineBackground",
          "BufferLineGroupLabel",
          "BufferLineOffsetSeparator",

          -- nvim-tree
          "NvimTreeNormal",
          "NvimTreeNormalNC",
          "NvimTreeWinSeparator",
          "NvimTreeOpenedFile",

          -- popupmenu (: のコマンドライン補完など)
          -- 本体背景とスクロールバー背景のみ透過。
          -- 選択中の項目 (PmenuSel) と scroll thumb (PmenuThumb) は
          -- 見えなくなると困るので残す。
          "Pmenu",
          "PmenuKind",
          "PmenuExtra",
          "PmenuSbar",

          -- which-key
          "NormalFloat",
          "FloatBorder",
          "FloatTitle",
          "WhichKey",
          "WhichKeyNormal",
          "WhichKeyBorder",
          "WhichKeyTitle",

          -- fzf
          "FzfLuaNormal",
          "FzfLuaBorder",
          "FzfLuaTitle",
          "FzfLuaPreviewNormal",
          "FzfLuaPreviewBorder",
          "FzfLuaPreviewTitle",

          -- telescope
          "TelescopeNormal",
          "TelescopeBorder",
          "TelescopeTitle",
          "TelescopePromptNormal",
          "TelescopePromptBorder",
          "TelescopeResultsNormal",
          "TelescopeResultsBorder",
          "TelescopePreviewNormal",
          "TelescopePreviewBorder",
        },
      })

      vim.cmd("TransparentEnable")

      -- snacks.nvim の通知(右上ポップアップ)は colorscheme が
      -- SnacksNotifier* に実際の bg を定義しており透過されないので、
      -- 接頭辞一括でクリアする(Error/Warn/Info/Border/Title など全派生)
      require("transparent").clear_prefix("SnacksNotifier")

      -- blink.cmp の補完メニュー(: のコマンドライン補完など)。
      -- BlinkCmpMenu / BlinkCmpMenuBorder 等が不透明 bg を持つので一括クリア。
      require("transparent").clear_prefix("BlinkCmp")
    end,
  },
}
