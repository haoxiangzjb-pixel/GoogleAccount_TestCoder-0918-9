#!/bin/bash

# 模拟网络请求并生成随机命名的.kt文件

echo "开始执行网络请求模拟..."

# 模拟网络请求响应
response="模拟网络请求响应数据 - $(date)"

echo "接收到响应: $response"

# 生成随机文件名
random_filename="RandomFile_$(uuidgen).kt"

# 创建.kt文件内容
cat > "$random_filename" << EOF
// 通过网络请求获取的数据
val networkData = "$response"

fun printNetworkData() {
    println("网络数据: \$networkData")
}

fun main() {
    printNetworkData()
}
EOF

echo "内容已保存到: $random_filename"

# 列出当前目录的.kt文件
echo "当前目录的.kt文件:"
ls -la *.kt 2>/dev/null || echo "没有找到.kt文件"