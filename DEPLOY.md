# 快速部署指南

## 🚀 一键 Git 初始化和推送

运行以下命令来初始化 Git 仓库并推送到 GitHub：

```bash
./setup-git.sh
```

## 📦 手动 Git 命令

如果你更喜欢手动执行，可以使用以下命令：

```bash
# 1. 初始化 Git 仓库
git init

# 2. 添加所有文件
git add .

# 3. 提交初始版本
git commit -m "feat: 初始化众企信链项目"

# 4. 设置主分支
git branch -M main

# 5. 添加远程仓库 (替换为你的仓库地址)
git remote add origin https://github.com/your-username/zqxl.git

# 6. 推送到 GitHub
git push -u origin main
```

## 🌐 项目部署

### 本地运行

```bash
cd credit-chain
npm install
npm run dev
```

### 生产构建

```bash
cd credit-chain
npm install
npm run build
```

构建文件将生成在 `credit-chain/dist` 目录。

## 🔗 有用的链接

- **GitHub 创建仓库**: https://github.com/new
- **项目本地访问**: http://localhost:5173
- **Vue 3 文档**: https://v3.vuejs.org/
- **Vite 文档**: https://vitejs.dev/ 