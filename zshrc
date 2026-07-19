# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="random"

# ohmyzsh tmux plugin config
ZSH_TMUX_AUTOSTART=true
ZSH_TMUX_AUTOCONNECT=true

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git bundler tmux)

# You may need to manually set your language environment
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8"

# mute system
unsetopt beep

# aliases
alias ls="ls --color=auto"
alias ll="ls -al"
alias grep="grep --color=auto"

alias e="exit"
alias pn="pnpm"
alias S="source $HOME/.zshrc"

# alias quick jump
alias ch="cd $HOME"
alias cc="cd $HOME/Code"
alias cw="cd $HOME/WorkSpace"
alias cg="cd $HOME/Gitee"
alias cr="cd $HOME/Repo"
alias cck="cd $HOME/Code/bak"
alias ccb="cd $HOME/Code/blog"
alias coc="cd $HOME/Code/coc"

if grep -qi microsoft /proc/version 2>/dev/null; then
  alias obs="cd /mnt/e/GitHub/obsidian"
else
  alias obs="cd $HOME/Code/obsidian"
fi

# alias quick start server
alias blog="cd $HOME/Code/blog; bash ./script/start.sh"
alias stopblog="cd $HOME/Code/blog; bash ./script/stop.sh"

# alias file
export OH_MY_ZSH="$HOME/.oh-my-zsh"
export zshrc="$HOME/.zshrc"
export initvim="$HOME/.config/nvim/init.vim"

# need to install proxychains4, see https://github.com/rofl0r/proxychains-ng
alias pc="proxychains4"
# need to install neofetch, see https://github.com/dylanaraps/neofetch
alias neo="neofetch"

# load custom config
if [ -f ~/.myzshrc ]; then
  source ~/.myzshrc
fi

# 启用 oh-my-zsh
source $ZSH/oh-my-zsh.sh

export VISUAL=nvim
export EDITOR=nvim

# install electron from taobao
export ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/
export ELECTRON_BUILDER_BINARIES_MIRROR=https://npmmirror.com/mirrors/electron-builder-binaries/

# 登录远程系统
alias login="ssh $user@$host"

# 远程服务器端口转发
function get_authssh_port() {
  ps -ef | grep autossh | grep -v grep | awk 'NR==1{print $2}'
}
alias lp="autossh -M 7700 -D 7891 $user@$host -N -f"
alias klp="kill '$(get_authssh_port)'"
alias tlp="echo -e '\x1dclose\x0d' | proxychains4 telnet google.com 80"
alias slp="S;klp;lp;tlp"

# tmux 快捷命令
alias tkp='tmux kill-pane -t'

# 关闭“括号粘贴”模式，粘贴出现 ^[[200~ 等字符
unset zle_bracketed_paste

