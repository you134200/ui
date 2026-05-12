#!/bin/bash

# 定义你的路径
USER_NAME="you134200"
REPO_NAME="ui"

echo "-----------------------------------"
echo "正在从 ${USER_NAME} 的镜像库安装 s-ui..."
echo "-----------------------------------"

# 1. 检查并安装必要依赖
if ! command -v curl &> /dev/null; then
    echo "正在安装 curl..."
    apt-get update && apt-get install -y curl || yum install -y curl
fi

# 2. 创建并进入目录
mkdir -p /usr/local/s-ui
cd /usr/local/s-ui

# 3. 下载 Releases 里的 87MB 主程序 (sui)
echo "正在下载主程序..."
curl -L "https://github.com/${USER_NAME}/${REPO_NAME}/releases/download/v1/sui" -o sui
chmod +x sui

# 4. 下载管理脚本 (s-ui.sh)
echo "正在下载管理脚本..."
curl -L "https://raw.githubusercontent.com/${USER_NAME}/${REPO_NAME}/main/s-ui.sh" -o s-ui.sh
chmod +x s-ui.sh

# 5. 下载服务文件 (s-ui.service)
echo "正在配置系统服务..."
curl -L "https://raw.githubusercontent.com/${USER_NAME}/${REPO_NAME}/main/s-ui.service" -o /etc/systemd/system/s-ui.service

# 6. 创建快捷方式，让你可以直接输入 s-ui 呼出菜单
ln -sf /usr/local/s-ui/s-ui.sh /usr/bin/s-ui

# 7. 启动面板
systemctl daemon-reload
systemctl enable s-ui
systemctl restart s-ui

echo "-----------------------------------"
echo "s-ui 安装成功！"
echo "使用说明："
echo "1. 输入 s-ui 即可管理面板"
echo "2. 如果是新安装，请记得在防火墙放行面板端口"
echo "-----------------------------------"
