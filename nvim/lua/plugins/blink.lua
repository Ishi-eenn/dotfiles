return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      -- 背景を透過(transparent.nvim の clear_prefix("BlinkCmp"))すると
      -- 補完メニューは元々ボーダー無し(背景ブロックのみ)で境界が消えるため、
      -- 線ボーダーを付けて「枠だけ」見えるようにする。内部は透過のまま。
      menu = { border = "rounded" },
      documentation = { window = { border = "rounded" } },
    },
    signature = { window = { border = "rounded" } },
  },
}
