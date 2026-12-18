local M = {}

function M.relpath(from, to)
  local a = vim.split(vim.fs.normalize(from), "/", { plain = true, trimempty = true })
  local b = vim.split(vim.fs.normalize(to), "/", { plain = true, trimempty = true })
  local i = 1
  while i <= #a and i < #b and a[i] == b[i] do
    i = i + 1
  end
  local parts = {}
  for _ = i, #a do
    parts[#parts + 1] = ".."
  end
  vim.list_extend(parts, b, i)
  return table.concat(parts, "/")
end

function M.insert_link()
  require("blink.cmp").hide()
  local buf = vim.api.nvim_get_current_buf()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local root = vim.fn.resolve(vim.fn.expand(vim.g.vimwiki_list[1].path))
  local dir = vim.fn.resolve(vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":p:h"))
  Snacks.picker.files({
    cwd = root,
    confirm = function(picker, item)
      picker:close()
      if not item then
        return
      end
      local name = vim.fn.fnamemodify(item.file, ":t:r"):gsub("_", " ")
      local link = ("[%s](%s)"):format(name, M.relpath(dir, vim.fs.joinpath(root, item.file)))
      vim.api.nvim_buf_set_text(buf, row - 1, col, row - 1, col, { link })
      vim.api.nvim_win_set_cursor(0, { row, col + #link })
      vim.cmd(col + #link >= #vim.api.nvim_get_current_line() and "startinsert!" or "startinsert")
    end,
  })
end

return M
