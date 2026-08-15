# Lipu Friends — WorkBuddy Skin

暹罗厘普主题皮肤，为 WorkBuddy 换上奶油薄荷粉色调的可爱外观。支持 macOS 与 Windows。

## 效果

- 侧边栏：薄荷绿底 + 粉色 logo 行 + 五只暹罗厘普角色装饰（Windows 上隐藏，见下）
- 聊天区：奶油色背景 + 输入框上方 lipu-group 全家福
- 底部用户卡片：飞鼠透明背景头像替换
- Workspace 加载页：lipu-world 大图替换默认动画

### 平台差异

Windows 的原生标题栏会遮挡侧栏顶部的五只角色贴纸（只露出被裁掉的一小条，观感更差），
因此 Windows 安装会额外注入 `theme/skin.win.css` 把它们隐藏；macOS 安装不加载该文件，外观完整。

## 快速安装

### macOS

```bash
git clone https://github.com/wenjingwangcharon/workbuddy-lipu-theme.git
cd workbuddy-lipu-theme
npm install
bash install.sh
```

完全退出 WorkBuddy (Cmd+Q)，重新打开即可。

### Windows

先完全退出 WorkBuddy（含系统托盘图标——Windows 会独占锁定 app.asar），然后在 PowerShell 中：

```powershell
git clone https://github.com/wenjingwangcharon/workbuddy-lipu-theme.git
cd workbuddy-lipu-theme
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

重新打开 WorkBuddy 即可。支持 `-AppAsar <path>` 手动指定安装位置，`-BuildOnly` 只构建不安装。

## 恢复默认

### macOS

```bash
bash restore.sh
```

### Windows

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1 "<备份目录>\app.asar"
```

备份位于 `%USERPROFILE%\.workbuddy\backups\workbuddy-lipu\` 下（不带参数运行 restore.ps1 会列出全部可用备份）。

## 配色

| 变量 | 色值 | 用途 |
|------|------|------|
| `--lipu-cream` | `#FFF6CE` | 主背景 |
| `--lipu-yellow` | `#FCE89A` | 顶栏 / hover |
| `--lipu-mint` | `#D4ECB0` | 侧边栏背景 |
| `--lipu-pink` | `#F4A8B5` | 按钮 / 强调 |
| `--lipu-blue` | `#A8C8E0` | 边框 / 链接 |
| `--lipu-text` | `#3D2C30` | 主文字 |
