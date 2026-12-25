return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  cmd = { "MasonToolsInstall", "MasonToolsUpdate" },
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    {
      "williamboman/mason.nvim",
      event = { "BufReadPost" },
      cmd = "Mason",
      opts = {
        PATH = "append",
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      },
    },
  },
  config = function()
    require("mason").setup()
    require("mason-tool-installer").setup({
      ensure_installed = {
        -- Formatters
        "cbfmt",
        "shfmt",
        "prettierd",
        "commitlint",
        "clang-format",
        -- DAP
        -- 'codelldb',
        "bash-debug-adapter",
        "debugpy",
        "delve",
        "go-debug-adapter",
        "java-debug-adapter",
        "js-debug-adapter",
        "php-debug-adapter",
        "debugpy",
        -- LSPs
        "vim-language-server",
        "html-lsp",
        "astro-language-server",
        "typescript-language-server",
        "css-lsp",
        "eslint-lsp",
        "intelephense",
        "ltex-ls",
        "marksman",
        "clangd",
        "neocmakelsp",
        "json-lsp",
        "python-lsp-server",
        "ruby-lsp",
        "bash-language-server",
        -- 'hls',
        "ansible-language-server",
        "dockerfile-language-server",
        "yaml-language-server",
        "ruff",
        "sql-formatter",
        "nixfmt",
        "nil",
        -- "rust-analyzer",
        "gopls",
        "jdtls",
      },
      auto_update = true,
      debounce_hours = 2,
    })
  end,
}
