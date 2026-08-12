#!/bin/bash
SKIN=$1
TARGET="/Applications/WorkBuddy.app/Contents/Resources/app.asar"
BACKUP_DIR="$HOME/.workbuddy/backups/skin-switch"

if [[ "$SKIN" != "chiikawa" && "$SKIN" != "lipu" ]]; then
  echo "用法: ./switch-skin.sh [chiikawa|lipu]"
  exit 1
fi

mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)

if [[ "$SKIN" == "chiikawa" ]]; then
  SOURCE="$HOME/.workbuddy/backups/workbuddy-chiikawa/2026-08-11T12-01-08.601Z/app.asar"
elif [[ "$SKIN" == "lipu" ]]; then
  SOURCE="/tmp/workbuddy-chiikawa-theme/.work/app.lipu.asar"
fi

if [[ ! -f "$SOURCE" ]]; then
  echo "错误: 找不到 $SKIN 皮肤文件: $SOURCE"
  exit 1
fi

cp "$TARGET" "$BACKUP_DIR/${TIMESTAMP}-prev.asar"
cp "$SOURCE" "$TARGET"

CURRENT=$(if npx asar list "$TARGET" 2>/dev/null | grep -q "lipu-skin.css"; then echo "lipu"; elif npx asar list "$TARGET" 2>/dev/null | grep -q "chiikawa-skin.css"; then echo "chiikawa"; else echo "unknown"; fi)

echo "已切换到 $CURRENT 皮肤"
echo "备份: $BACKUP_DIR/${TIMESTAMP}-prev.asar"
echo "请退出并重启 WorkBuddy 生效"
