return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
     -- 项目根目录查找：向上找 .git 作为根，找不到则用当前工作目录
  init = function()
    vim.g.neo_tree_root = function()
      return vim.fs.root(0, ".git") or vim.uv.cwd()
    end
  end,

  keys = {
    -- [项目根目录文件树]：以 LSP/项目根（.git）为根
    {
      "<leader>fe",
      function()
        require("neo-tree.command").execute({ toggle = true, dir = vim.g.neo_tree_root() })
      end,
      desc = "Explorer NeoTree (Root Dir)",
    },

    -- [当前工作目录文件树]：跟随 cwd
    {
      "<leader>fE",
      function()
        require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
      end,
      desc = "Explorer NeoTree (cwd)",
    },

    -- 简短别名：<leader>e / <leader>E 等价于上面两个
    { "<leader>e", "<leader>fe", desc = "Explorer NeoTree (Root Dir)", remap = true },
    { "<leader>E", "<leader>fE", desc = "Explorer NeoTree (cwd)", remap = true },

    -- [Git 状态树]：以 git status 为视图
    {
      "<leader>ge",
      function()
        require("neo-tree.command").execute({ source = "git_status", toggle = true })
      end,
      desc = "Git Explorer",
    },

    -- [Buffer 树]：以打开的 buffer 为视图
    {
      "<leader>be",
      function()
        require("neo-tree.command").execute({ source = "buffers", toggle = true })
      end,
      desc = "Buffer Explorer",
    },

    -- [焦点切换]：在文件窗口和目录树之间互相跳转
    {
      "<leader>o",
      function()
        if vim.bo.filetype == "neo-tree" then
          vim.cmd.wincmd("l") -- 在树里则跳回文件窗口
        else
          vim.cmd.wincmd("h") -- 否则跳到左侧树窗口
        end
      end,
      desc = "Toggle Focus Explorer",
    },
  },

  -- 停用（:LazyExtras 移除）时安全关闭
  deactivate = function()
    pcall(vim.cmd, "Neotree close")
  end,

  opts = {
    sources = { "filesystem", "buffers", "git_status" },
    filesystem = {
      bind_to_cwd = false, -- 不强制绑定 cwd，跟随项目根
      follow_current_file = { enabled = true }, -- 打开文件树时定位当前文件
      use_libuv_file_watcher = true, -- 外部文件变化自动刷新
    },
    window = {
      mappings = {
        -- 导航（与 nvim-tree 习惯一致）
        ["l"] = "open", -- 展开 / 打开
        ["h"] = "close_node", -- 折叠节点
        ["<space>"] = "none", -- 禁用默认的空格折叠

        -- Y：复制节点完整路径到系统剪贴板
        ["Y"] = {
          function(state)
            local node = state.tree:get_node()
            local path = node:get_id()
            vim.fn.setreg("+", path, "c")
          end,
          desc = "Copy Path to Clipboard",
        },

        -- O：用系统默认应用打开（跨平台，不依赖 LazyVim 全局）
        ["O"] = {
          function(state)
            local path = state.tree:get_node().path
            if vim.fn.has("mac") == 1 then
              vim.fn.system({ "open", path })
            elseif vim.fn.has("unix") == 1 then
              vim.fn.system({ "xdg-open", path })
            else
              vim.cmd("silent !start " .. vim.fn.fnameescape(path))
            end
          end,
          desc = "Open with System Application",
        },

        -- P：预览模式（在当前窗口预览，不跳转焦点）
        ["P"] = { "toggle_preview", config = { use_float = false } },
      },
    },
  },
  }
}
