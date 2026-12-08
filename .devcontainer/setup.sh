#!/usr/bin/env bash
# ラボの機器のイメージを作り、lab コマンドを使えるようにする
set -e
cd "$(dirname "$0")/.."
chmod +x lab
sudo ln -sf "$PWD/lab" /usr/local/bin/lab
docker build -q -t netlab-node:1 images/node
