# Lipu Friends — WorkBuddy Skin

暹罗厘普主题皮肤，为 WorkBuddy 换上奶油薄荷粉色调的可爱外观。

## 效果

- 侧边栏：薄荷绿底 + 粉色 logo 行 + 五只暹罗厘普角色装饰
- 聊天区：奶油色背景 + 输入框上方 lipu-group 全家福
- 底部用户卡片：飞鼠透明背景头像替换
- Workspace 加载页：lipu-world 大图替换默认动画

## 文件结构

```
lipu-theme/
├── theme/
│   ├── skin.css              # 皮肤主样式
│   ├── lipu-angry.png        # 侧边栏 logo 替换（乌萨奇愤怒脸）
│   ├── lipu-char-1.png       # topbar 角色1
│   ├── lipu-char-2.png       # topbar 角色2
│   ├── lipu-char-3.png       # topbar 角色3
│   ├── lipu-char-4.png       # topbar 角色4
│   ├── lipu-char-5.png       # topbar 角色5
│   ├── lipu-group.png        # 输入框上方全家福
│   ├── lipu-world.png        # 加载页大图
│   └── transparent_pointing.png  # 用户卡片飞鼠
├── switch-skin.sh            # 皮肤切换脚本
└── README.md
```

## 安装

依赖 [workbuddy-chiikawa-theme](https://github.com/wenjingwangcharon/workbuddy-chiikawa-theme) 的打包工具链。

```bash
# 1. 克隆 chiikawa 工具链
git clone https://github.com/wenjingwangcharon/workbuddy-chiikawa-theme.git /tmp/workbuddy-chiikawa-theme

# 2. 克隆本仓库
git clone https://github.com/wenjingwangcharon/workbuddy-lipu-theme.git

# 3. 打包皮肤 asar
cd /tmp/workbuddy-chiikawa-theme
node scripts/patch-theme.mjs \
  --source "/Applications/WorkBuddy.app/Contents/Resources/app.asar" \
  --output "/tmp/workbuddy-chiikawa-theme/.work/app.lipu.asar" \
  --skin "path/to/workbuddy-lipu-theme/theme/skin.css" \
  --work "/tmp/wb-lipu"

# 4. 部署
cp /tmp/workbuddy-chiikawa-theme/.work/app.lipu.asar \
   /Applications/WorkBuddy.app/Contents/Resources/app.asar

# 5. 完全退出 WorkBuddy (Cmd+Q) 后重新打开
```

## 切换皮肤

```bash
./switch-skin.sh lipu    # 切换到 Lipu 皮肤
./switch-skin.sh chiikawa # 切换到 Chiikawa 皮肤
```

## 配色

| 变量 | 色值 | 用途 |
|------|------|------|
| `--lipu-cream` | `#FFF6CE` | 主背景 |
| `--lipu-yellow` | `#FCE89A` | 顶栏 / hover |
| `--lipu-mint` | `#D4ECB0` | 侧边栏背景 |
| `--lipu-pink` | `#F4A8B5` | 按钮 / 强调 |
| `--lipu-blue` | `#A8C8E0` | 边框 / 链接 |
| `--lipu-text` | `#3D2C30` | 主文字 |
