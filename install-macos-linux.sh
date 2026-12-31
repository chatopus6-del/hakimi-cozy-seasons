#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DST_PARENT="${HOME}/.gemini/config/plugins"
DST="${DST_PARENT}/hakimi-cozy-seasons"

if [ -d "${DST}" ]; then
  DST_REAL="$(cd -P "${DST}" && pwd)"
  if [ "${SRC}" = "${DST_REAL}" ]; then
    echo "[提示] 当前已在目标插件目录中，无需重复安装：${DST_REAL}"
    exit 0
  fi
fi

if [ ! -f "${SRC}/plugin.json" ] || [ ! -d "${SRC}/themes" ] || [ ! -d "${SRC}/assets" ]; then
  echo "[错误] 未找到完整的插件文件（plugin.json / themes / assets），请先完整解压后再运行。" >&2
  exit 1
fi

echo "正在安装「哈基米 · 温馨物语 (Hakimi Cozy Seasons)」动态壁纸主题插件..."
mkdir -p "${DST}"
rm -rf "${DST}/themes" "${DST}/assets"
mkdir -p "${DST}/themes" "${DST}/assets"
cp -f "${SRC}/plugin.json" "${DST}/"
cp -R "${SRC}/themes/." "${DST}/themes/"
cp -R "${SRC}/assets/." "${DST}/assets/"
[ -f "${SRC}/README.md" ] && cp -f "${SRC}/README.md" "${DST}/"
[ -f "${SRC}/LICENSE" ] && cp -f "${SRC}/LICENSE" "${DST}/"

echo "安装完成！插件已保存到：${DST}"
echo "请打开 Antigravity -> Plugins -> 哈基米 · 温馨物语 -> Themes 查看全部 3 套动态主题并点击 Apply。"
echo "（首次安装如未立即显示，重启一次 Antigravity 即可）"
