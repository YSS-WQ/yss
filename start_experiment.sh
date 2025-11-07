#!/bin/bash

# 启动PsychoJS实验的简单脚本

echo "======================================"
echo "   PsychoJS实验启动器"
echo "======================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "index.html" ]; then
    echo "错误：找不到index.html文件"
    echo "请确保在psycho_js_experiment目录中运行此脚本"
    exit 1
fi

# 检查Python是否安装
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "错误：未找到Python"
    echo "请安装Python 2.7或3.x版本"
    exit 1
fi

# 启动HTTP服务器
echo "正在启动HTTP服务器..."
echo "服务器将在端口8000运行"
echo ""
echo "请在浏览器中访问：http://localhost:8000"
echo ""
echo "按Ctrl+C停止服务器"
echo ""

$PYTHON_CMD -m http.server 8000
