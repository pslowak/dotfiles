return {
  {
    "shaunsingh/nord.nvim",
    config = function()
      -- nord's NonText (#3b4252) is almost invisible on its background
      -- snacks picker uses it for directories and hidden/ignored paths
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "nord",
        callback = function()
          for _, group in ipairs({
            "SnacksPickerDir",
            "SnacksPickerPathHidden",
            "SnacksPickerPathIgnored",
            "SnacksPickerGitStatusUntracked",
            "SnacksPickerTotals",
            "SnacksPickerBufFlags",
          }) do
            vim.api.nvim_set_hl(0, group, { link = "Comment" })
          end
        end,
      })
      vim.cmd.colorscheme("nord")
    end,
  },
}
