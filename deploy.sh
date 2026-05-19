#!/bin/bash
# 知行语录一键部署脚本
# 用法: bash deploy.sh "提交说明"

cd "$(dirname "$0")"

MSG="${1:-🔄 更新内容}"
BRANCH=$(git branch --show-current)

echo "📦 暂存文件..."
git add -A

echo "💾 提交: $MSG"
git commit -m "$MSG"

echo "🚀 推送到 $BRANCH..."
git push origin "$BRANCH"

echo ""
echo "✅ 部署完成！"
echo "🌐 访问: https://18970249631.github.io/zhxl-knowledge"
echo "📊 仓库: https://github.com/18970249631/zhxl-knowledge"
