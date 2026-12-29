#!/usr/bin/env bash
# 按固定 commit 拉取 RM 自瞄开源仓库；--latest 则拉默认分支最新
set -euo pipefail

DEST="sources"
MODE="pinned"
if [[ "${1:-}" == "--latest" ]]; then MODE="latest"; fi

mkdir -p "$DEST"

# name|url|commit
REPOS=(
  "rm_vision|https://github.com/chenjunnn/rm_vision.git|2ead8d019d2c2d3aeaf54173f79b3d3851994c79"
  "rm_auto_aim|https://github.com/chenjunnn/rm_auto_aim.git|f244d0e296327d73171311ec50bf5f88856077b1"
  "rm.cv.fans|https://github.com/julyfun/rm.cv.fans.git|6abd1bf359356d1d603766c4b3bcabbb1d6432b2"
  "awakening|https://github.com/WUST-RM/awakening.git|7a0c4ba7587f6b340325940232780ef7795526c5"
  "rmcs_auto_aim_v2|https://github.com/Alliance-Algorithm/rmcs_auto_aim_v2.git|4f4340956a989b0d3ecd4fbd94b1e72a301293cd"
  "autoaim_sentry_2025|https://github.com/Polyacetone/autoaim_sentry_2025.git|81670672910e14fead233e6d58a2defa168f61c6"
)

for item in "${REPOS[@]}"; do
  name="${item%%|*}"; rest="${item#*|}"
  url="${rest%%|*}"; commit="${rest#*|}"

  if [[ -d "$DEST/$name/.git" ]]; then
    echo "[skip] $name 已存在"
    continue
  fi

  echo "[clone] $name"
  git clone --depth 1 "$url" "$DEST/$name"

  if [[ "$MODE" == "pinned" ]]; then
    git -C "$DEST/$name" fetch --depth 1 origin "$commit" >/dev/null 2>&1 || true
    if git -C "$DEST/$name" checkout -q "$commit" 2>/dev/null; then
      echo "        -> pinned ${commit:0:7}"
    else
      echo "        !! 浅克隆拿不到 $commit，已保留默认分支最新版"
    fi
  fi
done

echo
echo "完成，目录：$DEST"
du -sh "$DEST"/* 2>/dev/null || true
