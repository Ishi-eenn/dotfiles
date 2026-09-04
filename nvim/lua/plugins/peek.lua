return {
  "toppair/peek.nvim",
  event = { "VeryLazy" },
  ft = { "markdown" },
  build = "deno task --quiet build:fast",
  config = function()
    require("peek").setup({
      auto_load = true, -- markdownバッファに切り替えたら自動で読み込む
      close_on_bdelete = true, -- バッファを閉じたらプレビューも閉じる
      syntax = true, -- コードブロックのシンタックスハイライト
      theme = "dark",
      update_on_change = true,
      app = "webview", -- 独立したwebview窓で開く（ブラウザ全体を開かない）
      throttle_at = 200000,
      throttle_time = "auto",
    })
    vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
    vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
  end,
  keys = {
    {
      "<leader>mp",
      function()
        local peek = require("peek")
        if peek.is_open() then
          peek.close()
        else
          peek.open()
        end
      end,
      ft = "markdown",
      desc = "Markdown Preview (peek toggle)",
    },
  },
}
