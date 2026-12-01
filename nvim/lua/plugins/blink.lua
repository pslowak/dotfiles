return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = "rafamadriz/friendly-snippets",
  event = "InsertEnter",
  opts = {
    keymap = { preset = "default" },
    completion = {
      list = { selection = { preselect = true, auto_insert = true } },
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    appearance = {
      nerd_font_variant = "normal",
    },
  },
}
