return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    spec = {
      {
        mode = { "n", "x" },
        {
          "<leader>w",
          group = "windows",
          proxy = "<c-w>",
          expand = function()
            return require("which-key.extras").expand.win()
          end,
        },
      }
    }
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show("{ global = false }")
      end,
      desc = "Buffer Keymaps (which-key)",
    },
  },
}
