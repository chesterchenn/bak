-- blink.cmp: 代码补全
return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  version = "*",
  opts = {
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    keymap = { preset = "enter", ["<C-y>"] = { "select_and_accept" }, },
  },
}
