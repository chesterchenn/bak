# LazyVim 插件说明

主目录文件: `$HOME/.config/nvim/`

## 备份

将现有的 nvim 目录复制至当前目录 `cp -rf ~/.config/nvim/. .`

## 同步

将当前目录同步至 nvim 目录

```bash
cp init.lua ~/.config/nvim/init.lua
cp lazy-lock.json ~/.config/nvim/lazy-lock.json
cp -rf lua/. ~/.config/nvim/lua/
```
