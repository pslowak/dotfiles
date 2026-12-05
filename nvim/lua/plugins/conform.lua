return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true }) end,
      mode = { "n", "x" },
      desc = "Format",
    },
  },
  opts = {
    formatters_by_ft = {
      rust = { "rustfmt" },
      go = { "goimports", "gofmt" },
      python = { "ruff_organize_imports", "ruff_format" },
      lua = { "stylua" },
      sh = { "shfmt" },
    },
    -- languages not listed: use the LSP formatter if there is one
    default_format_opts = { lsp_format = "fallback" },
    -- only format on save for languages listed above, so LSP-only
    format_on_save = function(bufnr)
      if require("conform").formatters_by_ft[vim.bo[bufnr].filetype] then
        return { timeout_ms = 500 }
      end
    end,
  },
}
