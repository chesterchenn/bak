-- 输入法自动切换：根据系统自动选择实现
--   - 原生 Linux：fcitx5-remote 关闭 fcitx5
--   - WSL：im-select.exe 切换 Windows 输入法
local uv = vim.uv or vim.loop
local im_group = vim.api.nvim_create_augroup("im-switch", { clear = true })

-- 静默、异步执行外部命令
local function run_async(cmd)
  vim.fn.jobstart(cmd, {
    detach = true, -- 进程脱离
    stdout = false, -- 不捕获输出
    stderr = false, -- 不捕获错误
  })
end

-- 判断是否运行在 WSL
local function is_wsl()
  if vim.env.WSL_DISTRO_NAME and vim.env.WSL_DISTRO_NAME ~= "" then
    return true
  end
  local f = io.open("/proc/version", "r")
  if not f then
    return false
  end
  local version = (f:read("*a") or ""):lower()
  f:close()
  return version:find("microsoft", 1, true) ~= nil or version:find("wsl", 1, true) ~= nil
end

-- WSL：通过 im-select.exe 切换 Windows 输入法（1033 英文 / 2052 中文）
local function setup_wsl_ime()
  local im_select = "/mnt/d/im-select/im-select.exe"
  if not uv.fs_stat(im_select) then
    vim.notify("未找到 im-select.exe: " .. im_select, vim.log.levels.WARN)
    return
  end

  local function switch_im(lang_code)
    run_async({ im_select, lang_code })
  end

  vim.api.nvim_create_autocmd("VimEnter", {
    group = im_group,
    pattern = "*",
    callback = function() switch_im("1033") end,
  })

  vim.api.nvim_create_autocmd("InsertEnter", {
    group = im_group,
    pattern = "*",
    callback = function() switch_im("2052") end,
  })

  vim.api.nvim_create_autocmd("InsertLeave", {
    group = im_group,
    pattern = "*",
    callback = function() switch_im("1033") end,
  })

  vim.api.nvim_create_autocmd("VimLeave", {
    group = im_group,
    pattern = "*",
    callback = function() switch_im("2052") end,
  })
end

-- 原生 Linux：退出插入模式时关闭 fcitx5 输入法
local function setup_fcitx5()
  if vim.fn.executable("fcitx5-remote") ~= 1 then
    return
  end

  vim.api.nvim_create_autocmd("InsertLeave", {
    group = im_group,
    pattern = "*",
    callback = function()
      run_async({ "fcitx5-remote", "-c" })
    end,
  })
end

if is_wsl() then
  setup_wsl_ime()
else
  setup_fcitx5()
end

-- LSP 快捷键（仅在 LSP attach 的 buffer 中生效）
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = "LSP: " .. desc })
    end
    map("gd", vim.lsp.buf.definition, "跳转定义")
    map("gr", vim.lsp.buf.references, "查找引用")
    map("K", vim.lsp.buf.hover, "悬停文档")
    map("<leader>rn", vim.lsp.buf.rename, "重命名")
    map("<leader>ca", vim.lsp.buf.code_action, "代码操作")
  end,
})
