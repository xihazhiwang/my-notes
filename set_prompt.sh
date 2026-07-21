#!/usr/bin/env bash
# 统一提示符 user@IPv4，兼容 bash/zsh/ash，修复OhMyZsh sh执行报错
# 自动切换zsh执行，避免sh解析zsh配置抛错

# 如果当前shell是zsh，重新用zsh跑本脚本，退出原sh流程
if [[ "$SHELL" == *zsh && "$0" != "$ZSH_ARGZERO" ]]; then
    exec zsh "$0" "$@"
fi

# --------------------------
# 仅提取IPv4，不加载任何用户配置
# --------------------------
get_local_ip() {
    if [[ "$(uname -s)" == "Darwin" ]]; then
        # macOS 仅inet ipv4，排除127
        ifconfig 2>/dev/null | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | head -n1
    elif [[ -f /etc/alpine-release ]]; then
        # Alpine 只inet ipv4
        ip addr show 2>/dev/null | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | cut -d/ -f1 | head -n1
    else
        # CentOS/Ubuntu
        hostname -I 2>/dev/null | awk '{print $1}'
    fi
}
LOCAL_IP=$(get_local_ip)
CUR_USER="$USER"

# --------------------------
# ZSH 分支（macOS/服务器zsh/OhMyZsh/p10k）
# --------------------------
if [[ "$SHELL" == *zsh ]]; then
    RC="$HOME/.zshrc"
    touch "$RC"
    sed -i '' '/^export PS1=/d' "$RC" 2>/dev/null
    # zsh彩色PS1，兼容OhMyZsh，不覆盖p10k的话可追加到末尾
    PS1_LINE="export PS1=\"%F{green}[%n@${LOCAL_IP}]%f %F{cyan}%~%f \\\$ \""
    echo "$PS1_LINE" >> "$RC"
    # 仅刷新PS1，不完整source .zshrc（避免加载p10k/fzf抛错）
    eval "$PS1_LINE"
# --------------------------
# BASH 分支 Ubuntu/CentOS
# --------------------------
elif [[ "$SHELL" == *bash ]]; then
    RC="$HOME/.bashrc"
    touch "$RC"
    sed -i '/^export PS1=/d' "$RC" 2>/dev/null
    PREFIX="\[\033[01;32m\]${CUR_USER}@${LOCAL_IP}\[\033[00m\]"
    DIR="\[\033[01;34m\]\w\[\033[00m\]"
    PS1_LINE="export PS1=\"[${PREFIX}] ${DIR} \\\$ \""
    echo "$PS1_LINE" >> "$RC"
    eval "$PS1_LINE"
# --------------------------
# Alpine ash 原生sh
# --------------------------
elif [[ -f /etc/alpine-release ]]; then
    RC="$HOME/.profile"
    touch "$RC"
    sed -i '/^export PS1=/d' "$RC" 2>/dev/null
    PS1_LINE="export PS1=\"[${CUR_USER}@${LOCAL_IP}] \$PWD \$ \""
    echo "$PS1_LINE" >> "$RC"
    eval "$PS1_LINE"
fi

echo "✅ 提示符配置完成 | 格式：[${CUR_USER}@${LOCAL_IP}] 当前目录 $"
echo "当前shell: $SHELL | 本机IPv4: $LOCAL_IP"
