#!/bin/bash

USER_NAME="you134200"
REPO_NAME="ui"

echo "-----------------------------------"
echo "正在从 ${USER_NAME} 的镜像库安装 s-ui..."
echo "-----------------------------------"

mkdir -p /usr/local/s-ui
cd /usr/local/s-ui

# 下载主程序
curl -L "https://github.com/${USER_NAME}/${REPO_NAME}/releases/download/v1/sui" -o sui
chmod +x sui

# 下载脚本
curl -L "https://raw.githubusercontent.com/${USER_NAME}/${REPO_NAME}/main/s-ui.sh" -o s-ui.sh
chmod +x s-ui.sh

# 下载服务
curl -L "https://raw.githubusercontent.com/${USER_NAME}/${REPO_NAME}/main/s-ui.service" -o /etc/systemd/system/s-ui.service

# 快捷命令
ln -sf /usr/local/s-ui/s-ui.sh /usr/bin/s-ui

systemctl daemon-reload
systemctl enable s-ui
systemctl restart s-ui

echo "s-ui 安装成功！输入 s-ui 即可使用。"
