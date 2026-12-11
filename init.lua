-- bootstrap lazy.nvim, LazyVim and your plugins
-- require("config.lazy"
if vim.g.vscode then
  -- VSCode extension
  local vscode = require("vscode")
  local function map(mode, lhs, rhs)
    vim.keymap.set(mode, lhs, function()
      vscode.call(rhs)
    end, { silent = true, noremap = true })
  end

  map("n", "zM", "editor.foldAll")
  map("n", "zR", "editor.unfoldAll")
  map("n", "zc", "editor.fold")
  map("n", "zC", "editor.foldRecursively")
  map("n", "zo", "editor.unfold")
  map("n", "zO", "editor.unfoldRecursively")
  map("n", "za", "editor.toggleFold")
  vim.opt.clipboard = "unnamedplus"
else
  require("config.lazy")
end
