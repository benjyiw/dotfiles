return {
  "vimwiki/vimwiki",
  init = function()
    vim.g.vimwiki_list = {
      {
        path = "~/vimwiki/",
        syntax = "markdown",
        ext = ".md",
        auto_diary_index = 1,
        links_space_char = "_",
      },
    }
    vim.g.vimwiki_global_ext = 0
    vim.g.vimwiki_markdown_link_ext = 1
    vim.g.vimwiki_table_mappings = 0
    vim.g.vimwiki_url_maxsave = 0
  end,
  ft = { "vimwiki", "markdown" },
  -- moved off <leader>w (LazyVim's windows group) to <leader>v.
  -- vs isn't a vimwiki default, added for iTerm's missing Shift-Enter. No tab mappings: LazyVim uses buffers.
  keys = {
    { "<leader>vv", "<Plug>VimwikiIndex", desc = "Vimwiki: open index" },
    { "<leader>vi", "<Plug>VimwikiDiaryIndex", desc = "Vimwiki: open diary index" },
    { "<leader>v<leader>w", "<Plug>VimwikiMakeDiaryNote", desc = "Vimwiki: today's diary note" },
    { "<leader>vt", "<Plug>VimwikiMakeTomorrowDiaryNote", desc = "Vimwiki: tomorrow's diary note" },
    { "<leader>vd", "<Plug>VimwikiMakeDiaryNote", desc = "Vimwiki: today's diary note" },
    { "<leader><cr>", "<Plug>VimwikiFollowLink", desc = "Vimwiki: follow link" },
    { "<leader>vs", "<Plug>VimwikiSplitLink", desc = "Vimwiki: open link in split" },
    { "<leader>vp", "<Plug>VimwikiDiaryPrevDay", ft = { "vimwiki", "markdown" }, desc = "Vimwiki: previous diary day" },
    { "<leader>vn", "<Plug>VimwikiDiaryNextDay", ft = { "vimwiki", "markdown" }, desc = "Vimwiki: next diary day" },
    { "<leader>vx", "<Plug>VimwikiToggleListItem", ft = { "vimwiki", "markdown" }, desc = "Vimwiki: toggle checkbox" },
    {
      "<C-f>",
      function()
        require("util.vimwiki").insert_link()
      end,
      mode = "i",
      ft = { "vimwiki", "markdown" },
      desc = "Vimwiki: fuzzy-insert link",
    },
    {
      "[[",
      function()
        require("util.vimwiki").insert_link()
      end,
      mode = "i",
      ft = { "vimwiki", "markdown" },
      desc = "Vimwiki: fuzzy-insert link",
    },
  },
  config = function()
    vim.api.nvim_create_autocmd("BufNewFile", {
      -- vimwiki resolves symlinks in its wiki path, so match the real path too
      pattern = vim.fn.resolve(vim.fn.expand("~/vimwiki")) .. "/diary/[0-9]*.md",
      callback = function(args)
        local date = vim.fn.fnamemodify(args.file, ":t:r")
        vim.api.nvim_buf_set_lines(args.buf, 0, 0, false, { "# " .. date })
      end,
    })
  end,
}
