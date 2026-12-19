return {
  "brianhuster/live-preview.nvim",
  cmd = "LivePreview",
  config = function()
    -- serve from the file's dir so files outside cwd work
    require("livepreview.config").set({ dynamic_root = true })
    -- plugin bug: etag is mtime only, so same-named files share it and the browser shows a stale cache
    local etag = require("livepreview.server.utils.etag")
    local generate = etag.generate
    etag.generate = function(path)
      local tag = generate(path)
      return tag and tag .. "-" .. vim.uri_encode(path) -- uv callback, no vim.fn
    end
  end,
  keys = {
    {
      "<leader>vm",
      function()
        local file = vim.api.nvim_buf_get_name(0)
        if require("livepreview").is_running() and vim.g.livepreview_file == file then
          vim.cmd.LivePreview("close")
        else
          vim.g.livepreview_file = file
          vim.cmd.LivePreview("start")
        end
      end,
      ft = { "markdown", "vimwiki" },
      desc = "Markdown preview",
    },
  },
}
