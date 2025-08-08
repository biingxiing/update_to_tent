# GitHub到腾讯云COS自动更新脚本

这个脚本可以自动从GitHub releases下载文件，并上传到腾讯云COS，同时清理旧文件。

## 功能

1. 从GitHub指定的release下载所有文件
2. 清空腾讯云COS指定文件夹的内容
3. 将下载的文件上传到腾讯云COS

## 文件说明

- `update_from_github.py` - 主要的Python脚本
- `requirements.txt` - Python依赖包列表
- `run_update.sh` - 运行脚本的Shell脚本（包含环境变量设置）
- `README.md` - 说明文档

## 配置

### 腾讯云配置
脚本使用以下环境变量：
- `TENCENT_SECRET_ID` - 腾讯云SecretId
- `TENCENT_SECRET_KEY` - 腾讯云SecretKey
- `TENCENT_COS_REGION` - COS区域
- COS存储桶名称：固定为 `gankinterview-1300515830`

### GitHub配置
- 目标仓库：`mikezhouhan/gank-interview-client-releases`
- 目标版本：通过命令行参数指定
- 目标文件夹：默认为 `auto_updater`，可通过参数自定义

## 使用方法

### 方法1：使用Shell脚本（推荐）
```bash
chmod +x run_update.sh

# 基本用法：指定版本号
./run_update.sh v1.1.7

# 自定义文件夹
./run_update.sh v1.1.7 my_folder
```

### 方法2：直接使用Python脚本
```bash
# 设置环境变量
export TENCENT_SECRET_ID=your_secret_id
export TENCENT_SECRET_KEY=your_secret_key
export TENCENT_COS_REGION=your_region

# 安装依赖
pip3 install -r requirements.txt

# 运行脚本 - 基本用法
python3 update_from_github.py v1.1.7

# 运行脚本 - 自定义文件夹
python3 update_from_github.py v1.1.7 --folder my_folder

# 查看帮助
python3 update_from_github.py --help
```

### 参数说明
- `version`：必需参数，GitHub release版本号（如：v1.1.7, v2.0.0等）
- `--folder`：可选参数，腾讯云COS目标文件夹名称，默认为 `auto_updater`

### 使用示例
```bash
# 更新到v1.1.7版本，使用默认文件夹auto_updater
./run_update.sh v1.1.7

# 更新到v2.0.0版本，使用默认文件夹auto_updater
./run_update.sh v2.0.0

# 更新到v1.1.7版本，使用自定义文件夹release_files
./run_update.sh v1.1.7 release_files

# 如果没有提供参数，会显示用法说明
./run_update.sh
```

## 依赖

- Python 3.6+
- requests
- cos-python-sdk-v5

## 测试结果

脚本已经成功测试，能够：
✅ 从GitHub下载12个文件（包括dmg、zip、exe和yml文件）
✅ 清空腾讯云COS的auto_updater文件夹（删除了12个旧文件）
✅ 成功上传所有文件到腾讯云COS存储桶 `gankinterview-1300515830`
✅ 支持通过参数指定不同的GitHub release版本
✅ 支持自定义目标文件夹名称

## 注意事项

1. 确保腾讯云账号有COS的读写权限
2. 确保网络连接正常，能够访问GitHub和腾讯云
3. 大文件上传可能需要较长时间，请耐心等待
4. 脚本会自动创建临时目录下载文件，完成后自动清理

## 错误处理

脚本包含完整的错误处理机制：
- 环境变量检查
- 网络请求异常处理
- 腾讯云API异常处理
- 详细的日志输出

如果遇到问题，请查看控制台输出的错误信息。
