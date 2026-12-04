return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    bigfile = { enabled = true },
    picker = {
      enabled = true,
      -- show dotfiles by default; the in-picker toggle (alt-h) is taken by AeroSpace
      sources = {
        files = { hidden = true },
        grep = { hidden = true },
        explorer = { hidden = true },
      },
    },
    explorer = { enabled = true },
  },
  keys = {
    -- quick access
    { "<leader>e", function() require("snacks").explorer() end, desc = "File explorer" },
    { "<leader><space>", function() require("snacks").picker.files() end, desc = "Find files" },
    { "<leader>,", function() require("snacks").picker.buffers() end, desc = "Switch buffer" },
    { "<leader>/", function() require("snacks").picker.grep() end, desc = "Grep" },
    -- find
    { "<leader>ff", function() require("snacks").picker.files() end, desc = "Find files" },
    { "<leader>fg", function() require("snacks").picker.grep() end, desc = "Live grep" },
    { "<leader>fb", function() require("snacks").picker.buffers() end, desc = "Buffers" },
    { "<leader>fo", function() require("snacks").picker.recent() end, desc = "Recent files" },
    { "<leader>fh", function() require("snacks").picker.help() end, desc = "Help tags" },
    { "<leader>fr", function() require("snacks").picker.lsp_references() end, desc = "LSP references" },
    { "<leader>fs", function() require("snacks").picker.lsp_symbols() end, desc = "Document symbols" },
    -- git
    { "<leader>gg", function() require("snacks").lazygit() end, desc = "Lazygit" },
    { "<leader>gs", function() require("snacks").picker.git_status() end, desc = "Git status" },
  },
}
