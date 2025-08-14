#!/bin/bash

# 众企信链项目 Git 初始化和 GitHub 推送脚本
# 使用方法：chmod +x setup-git.sh && ./setup-git.sh

echo "🚀 开始初始化 Git 仓库..."

# 检查是否已经初始化 Git
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    echo "✅ Git 仓库初始化完成"
else
    echo "ℹ️  Git 仓库已存在，跳过初始化"
fi

# 添加所有文件到暂存区
echo "📁 添加文件到暂存区..."
git add .

# 检查是否有文件在暂存区
if git diff --staged --quiet; then
    echo "⚠️  没有文件需要提交"
else
    # 提交初始版本
    echo "💾 提交初始版本..."
    git commit -m "feat: 初始化众企信链项目

- 添加 Vue 3 + Vite 构建的信用链平台
- 包含首页、链信、众信、动态、登录等页面
- 配置路由和用户认证系统
- 添加项目文档和部署说明"

    echo "✅ 初始提交完成"
fi

# 设置主分支名为 main
echo "🔄 设置主分支为 main..."
git branch -M main

echo ""
echo "🎯 接下来需要手动执行以下步骤："
echo ""
echo "1. 在 GitHub 上创建新仓库 'zqxl'"
echo "   访问: https://github.com/new"
echo ""
echo "2. 将本地仓库关联到 GitHub 远程仓库："
echo "   git remote add origin https://github.com/YOUR_USERNAME/zqxl.git"
echo ""
echo "3. 推送代码到 GitHub："
echo "   git push -u origin main"
echo ""
echo "或者如果你已经有了仓库地址，可以直接运行："
echo ""

# 提示用户输入仓库地址
read -p "🔗 请输入你的 GitHub 仓库地址 (例如: https://github.com/username/zqxl.git)，或按 Enter 跳过: " repo_url

if [ ! -z "$repo_url" ]; then
    echo "🔗 添加远程仓库..."
    
    # 检查是否已经有 origin 远程仓库
    if git remote get-url origin > /dev/null 2>&1; then
        echo "⚠️  远程仓库 origin 已存在，正在更新..."
        git remote set-url origin "$repo_url"
    else
        git remote add origin "$repo_url"
    fi
    
    echo "📤 推送到远程仓库..."
    if git push -u origin main; then
        echo "🎉 成功推送到 GitHub!"
        echo "🌐 你的项目现在可以在这里访问: $repo_url"
    else
        echo "❌ 推送失败，请检查仓库地址和权限"
        echo "💡 你可能需要先在 GitHub 上创建仓库，或者检查认证设置"
    fi
else
    echo "⏭️  跳过远程仓库设置"
    echo ""
    echo "📋 稍后可以使用以下命令手动设置："
    echo "   git remote add origin YOUR_REPO_URL"
    echo "   git push -u origin main"
fi

echo ""
echo "🔍 当前 Git 状态："
git status --short
echo ""
echo "📊 提交历史："
git log --oneline -5

echo ""
echo "✨ Git 设置完成！"
echo ""
echo "🔧 常用 Git 命令："
echo "   git status          - 查看仓库状态"
echo "   git add .           - 添加所有更改"
echo "   git commit -m 'msg' - 提交更改"
echo "   git push            - 推送到远程仓库"
echo "   git pull            - 拉取远程更新"
echo "" 