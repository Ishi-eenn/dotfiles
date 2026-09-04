return {
  -- LazyVim の Rust 拡張を有効化。
  -- rustaceanvim(rust-analyzer 連携)、crates.nvim(Cargo.toml 補助)、
  -- treesitter / conform(rustfmt)などをまとめて導入する。
  { import = "lazyvim.plugins.extras.lang.rust" },

  -- rust-analyzer の設定。AtCoder では単一ファイルを直接開くことが多いので、
  -- Cargo プロジェクト外の *.rs でも診断・補完が効くようにする。
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            -- 標準ライブラリのソースを使った補完・ジャンプを有効化。
            cargo = { allFeatures = true },
            checkOnSave = true,
            check = { command = "clippy" },
          },
        },
      },
    },
  },
}
