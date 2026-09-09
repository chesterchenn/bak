local is_vscode = vim.g.vscode ~= nil

if is_vscode then
  require("config.lazy")
  require("config.keymaps")
  require("config.options")
else
  require("config.lazy")
  require("config.keymaps")
  require("config.options")
  require("config.autocmds")
end
