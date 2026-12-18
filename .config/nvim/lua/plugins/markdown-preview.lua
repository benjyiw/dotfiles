return {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  ft = { "markdown", "vimwiki" },
  build = "cd app && npm install", -- mkdp#util#install isn't on the runtimepath during lazy's build
  init = function()
    vim.g.mkdp_filetypes = { "markdown", "vimwiki" }
  end,
  keys = {
    { "<leader>vm", "<cmd>MarkdownPreviewToggle<cr>", ft = { "markdown", "vimwiki" }, desc = "Markdown preview" },
  },
}
