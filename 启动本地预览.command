#!/bin/bash
# 本地预览：双击运行后浏览器会自动打开圣诞树
cd "$(dirname "$0")" || exit 1
PORT=8765
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done
echo "本地地址： http://127.0.0.1:$PORT/index.html"
echo "（关闭此窗口即停止服务）"
(sleep 1 && open "http://127.0.0.1:$PORT/index.html") &
python3 -m http.server "$PORT" --bind 127.0.0.1
