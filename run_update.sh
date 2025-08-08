#!/bin/bash

# 检查参数
if [ $# -eq 0 ]; then
    echo "用法: $0 <版本号> [文件夹名]"
    echo "例如: $0 v1.1.7"
    echo "例如: $0 v1.1.7 auto_updater"
    exit 1
fi

VERSION=$1
FOLDER=${2:-auto_updater}

# 设置腾讯云环境变量
export TENCENT_SECRET_ID=**
export TENCENT_SECRET_KEY=**
export TENCENT_COS_REGION=ap-beijing

echo "正在安装Python依赖..."
pip3 install -r requirements.txt --break-system-packages

echo "开始执行更新脚本..."
echo "版本: $VERSION"
echo "目标文件夹: $FOLDER"
echo "目标存储桶: gankinterview-1300515830"

python3 update_from_github.py "$VERSION" --folder "$FOLDER"
