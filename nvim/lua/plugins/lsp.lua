-- LSP: 使用 Neovim 0.11+ 原生 API (vim.lsp.config / vim.lsp.enable)
return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "saghen/blink.cmp",
  },
  config = function()
    -- 统一注入 blink.cmp 的 LSP capabilities
    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    -- lua_ls: 识别 Neovim runtime，消除 vim 全局误报
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = {
            checkThirdParty = false,
            library = vim.api.nvim_get_runtime_file("", true),
          },
          diagnostics = {
            globals = { "vim" },
          },
        },
      },
    })

    vim.lsp.enable({ "ts_ls", "html", "cssls", "lua_ls" })
  end,
}
