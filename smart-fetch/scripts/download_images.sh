#!/bin/bash
# download_images.sh - 下载文章中的图片到本地
# 用法: ./download_images.sh <content.md路径> [输出目录]

set -e

CONTENT_FILE="$1"
OUTPUT_DIR="${2:-$(dirname "$CONTENT_FILE")}"
COUNTER=1

if [ -z "$CONTENT_FILE" ] || [ ! -f "$CONTENT_FILE" ]; then
  echo "用法: $0 <content.md路径> [输出目录]"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

# 提取所有图片 URL（Markdown 格式 + 直接 URL）
grep -oE '(https?://[^ )]+\.(jpg|jpeg|png|webp|gif|svg)[^ )]*)|!\[.*?\]\((https?://[^ )]+)\)' "$CONTENT_FILE" | \
grep -oE 'https?://[^ )]+' | sort -u | while read -r IMG_URL; do
  # 确定扩展名
  EXT=$(echo "$IMG_URL" | grep -oE '\.(jpg|jpeg|png|webp|gif|svg)' | head -1)
  [ -z "$EXT" ] && EXT=".webp"
  
  FILENAME=$(printf "img_%02d%s" "$COUNTER" "$EXT")
  FILEPATH="$OUTPUT_DIR/$FILENAME"
  
  # 根据域名设置 Referer
  REFERER=""
  case "$IMG_URL" in
    *xiaohongshu.com*|*xhscdn.com*)
      REFERER="https://www.xiaohongshu.com"
      ;;
    *weibo.com*|*sinaimg.cn*)
      REFERER="https://weibo.com"
      ;;
    *douyin.com*|*douyinpic.com*)
      REFERER="https://www.douyin.com"
      ;;
  esac
  
  echo "下载: $FILENAME <- $IMG_URL"
  
  if [ -n "$REFERER" ]; then
    curl -sL -o "$FILEPATH" \
      -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" \
      -H "Referer: $REFERER" \
      "$IMG_URL" 2>/dev/null
  else
    curl -sL -o "$FILEPATH" \
      -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" \
      "$IMG_URL" 2>/dev/null
  fi
  
  # 检查下载是否成功
  if [ -f "$FILEPATH" ] && [ -s "$FILEPATH" ]; then
    # 替换 content.md 中的 URL 为本地路径
    ESCAPED_URL=$(echo "$IMG_URL" | sed 's/[&/\]/\\&/g')
    sed -i '' "s|$ESCAPED_URL|$FILENAME|g" "$CONTENT_FILE" 2>/dev/null || true
    echo "  ✅ 已保存: $FILENAME"
  else
    rm -f "$FILEPATH"
    echo "  ❌ 下载失败"
  fi
  
  COUNTER=$((COUNTER + 1))
done

echo "完成！图片保存在: $OUTPUT_DIR"
