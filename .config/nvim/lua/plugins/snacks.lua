return {
  "folke/snacks.nvim",
  keys = {
    { "<leader>fi", LazyVim.pick("files", { ignored = true, hidden = true }), desc = "Find Files (incl. ignored)" },
  },
}
