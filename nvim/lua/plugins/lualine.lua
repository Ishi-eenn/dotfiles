return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- ステータスラインの中央セクション(section c / x)の背景を透過にする。
      -- transparent.nvim は StatusLine を透過するが、lualine は自前の
      -- ハイライト(lualine_c_normal 等)で bg を上書きするため、関数名
      -- (navic)の右側だけ colorscheme 由来の帯が残ってしまう。
      -- テーマの c.bg を "NONE" にして、モード表示(a)や git(b)の色付き
      -- ブロックは残しつつ、中央〜右の帯だけを透過させる。
      local theme = require("lualine.themes.auto")
      for _, mode in pairs(theme) do
        if mode.c then
          mode.c.bg = "NONE"
        end
      end

      opts.options = opts.options or {}
      opts.options.theme = theme
    end,
  },
}
