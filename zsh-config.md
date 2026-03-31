# 🖥️ Zsh 终端配置指南

> 适用于 macOS 初始化后的终端优化配置

---

## 🧠 一、基础说明

- zsh 是 macOS 默认 shell
- 安装 zsh **不会自动生成** `~/.zshrc`
- 配置文件需要手动创建或通过工具生成

---

## 📦 二、安装 zsh（可选）

```bash
brew install zsh
```

检查当前 shell：

```bash
echo $SHELL
```

---

## ⚙️ 三、初始化配置文件

```bash
touch ~/.zshrc
code ~/.zshrc
```

---

## 🚀 四、安装 oh-my-zsh（推荐）

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

作用：
- 自动生成 `.zshrc`
- 提供插件系统
- 优化终端体验

---

## 🔌 五、插件安装

### 1️⃣ 自动补全（autosuggestions）

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

---

### 2️⃣ 命令高亮（syntax highlighting）

```bash
git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

---

## 🔧 六、启用插件

编辑配置文件：

```bash
vim ~/.zshrc
```

修改：

```bash
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
```

⚠️ 注意：`zsh-syntax-highlighting` 必须放最后

---

## 🔄 七、应用配置

```bash
source ~/.zshrc
```

---

## 🎨 八、可选优化

### 自动提示颜色

```bash
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
```

---

### 提升补全性能

```bash
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
```

👉 添加到 `~/.zshrc`

---

## ✅ 九、检查是否生效

- 输入命令有灰色提示 → autosuggestions 正常
- 命令有颜色变化 → syntax highlighting 正常

---

## 💡 十、进阶建议

- 使用 powerlevel10k 美化终端
- 使用 alias 简化命令
- 配置 git prompt 提示分支

---

## 🧾 备注

```bash
# 重新加载配置
source ~/.zshrc
```

