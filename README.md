# My Ghostty Config

个人 [Ghostty](https://ghostty.org/) 终端配置，包含自定义配置、着色器特效和主题。

## 内容

- `config` — Ghostty 主配置文件（Rose Pine 配色、分屏快捷键、Tmux 兼容等）
- `shaders/` — 32 个 GLSL 着色器特效（CRT、矩阵、星空、烟花等）
- `themes/` — Tokyo Night 主题（day / night）

## 安装

### 方式一：一键安装脚本

```bash
curl -fsSL https://raw.githubusercontent.com/Annihilater/my-ghostty-config/master/install.sh | bash
```

脚本会将配置文件安装到 `~/.config/ghostty/`。如果目录已存在，会自动备份为 `~/.config/ghostty.bak.<timestamp>`。

### 方式二：Homebrew

```bash
brew tap Annihilater/tap
brew install ghostty-config
```

卸载：

```bash
brew uninstall ghostty-config
brew untap Annihilater/tap
```

### 方式三：手动安装

```bash
git clone https://github.com/Annihilater/my-ghostty-config.git
cd my-ghostty-config
./install.sh
```

## 卸载

```bash
rm -rf ~/.config/ghostty
```

如果安装时生成了备份，可以恢复：

```bash
mv ~/.config/ghostty.bak.<timestamp> ~/.config/ghostty
```

## 自定义

安装后直接编辑 `~/.config/ghostty/config` 即可。

着色器默认全部注释，取消注释即可启用，例如：

```
custom-shader-animation = always
custom-shader = shaders/starfield.glsl
```

## 快捷键

| 快捷键 | 功能 |
|---|---|
| `Ctrl+H/J/K/L` | 切换分屏（左/下/上/右） |
| `Ctrl+Shift+H/J/K/L` | 新建分屏 |
| `Cmd+Shift+Enter` | 自动方向新建分屏 |
| `Cmd+T` | 新建标签页 |
| `Cmd+Alt+Left/Right` | 切换标签页 |
| `Cmd+Shift+R` | 重载配置 |
| `Cmd+Shift+I` | 切换检查器 |
| `Cmd+F` | 导出滚动缓冲区并打开 |

## License

MIT
