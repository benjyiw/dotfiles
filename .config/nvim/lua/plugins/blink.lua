return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      list = {
        selection = {
          -- in prose, don't preselect the first item so <CR> inserts a newline
          -- unless you explicitly picked one with <C-n>/<C-p>
          preselect = function()
            return not vim.tbl_contains({ "markdown", "vimwiki" }, vim.bo.filetype)
          end,
        },
      },
    },
  },
}
