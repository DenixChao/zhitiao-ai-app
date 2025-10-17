#!/bin/bash

# 纸条作文AI - Xcode 清理脚本
# 用于清理 Xcode 构建缓存和 DerivedData

echo "🧹 开始清理 Xcode 缓存..."
echo ""

# 1. 清理 DerivedData
echo "📦 清理 DerivedData..."
if [ -d ~/Library/Developer/Xcode/DerivedData ]; then
    rm -rf ~/Library/Developer/Xcode/DerivedData
    echo "✅ DerivedData 已清理"
else
    echo "ℹ️  DerivedData 目录不存在"
fi

# 2. 清理项目构建目录
echo ""
echo "🔨 清理项目构建目录..."
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$PROJECT_DIR/build" ]; then
    rm -rf "$PROJECT_DIR/build"
    echo "✅ 项目 build 目录已清理"
else
    echo "ℹ️  项目 build 目录不存在"
fi

# 3. 清理 Xcode 缓存
echo ""
echo "💾 清理 Xcode 缓存..."
if [ -d ~/Library/Caches/com.apple.dt.Xcode ]; then
    rm -rf ~/Library/Caches/com.apple.dt.Xcode
    echo "✅ Xcode 缓存已清理"
else
    echo "ℹ️  Xcode 缓存目录不存在"
fi

# 4. 清理 Swift Package Manager 缓存（如果使用）
echo ""
echo "📦 清理 Swift Package Manager 缓存..."
if [ -d ~/Library/Caches/org.swift.swiftpm ]; then
    rm -rf ~/Library/Caches/org.swift.swiftpm
    echo "✅ SwiftPM 缓存已清理"
else
    echo "ℹ️  SwiftPM 缓存目录不存在"
fi

echo ""
echo "✅ 清理完成！"
echo ""
echo "📋 下一步操作："
echo "1. 打开 Xcode: open ZhitiaoPrototype.xcodeproj"
echo "2. 在 Xcode 中按 Shift+Cmd+K (Product → Clean Build Folder)"
echo "3. 重新编译: Cmd+B"
echo "4. 运行项目: Cmd+R"
echo ""

