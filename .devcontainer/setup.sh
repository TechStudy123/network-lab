#!/usr/bin/env bash
# ラボの機器のイメージを作り、lab コマンドを使えるようにする
set -e
cd "$(dirname "$0")/.."
chmod +x lab
sudo ln -sf "$PWD/lab" /usr/local/bin/lab
docker build -q -t netlab-node:1 images/node
# プロンプトのブランチの記号（専用のフォントが無いと文字化けする）を出さない
if command -v starship >/dev/null 2>&1; then
  f="$HOME/.config/starship.toml"; mkdir -p "$HOME/.config"
  grep -q '^\[git_branch\]' "$f" 2>/dev/null || printf '\n[git_branch]\nsymbol = ""\n' >> "$f"
fi
