# 众企信链 (Credit Chain)

一个基于 Vue 3 和 Vite 构建的企业信用链平台，致力于为企业提供信用管理和链接服务。

## 🚀 项目特性

- **现代化前端架构**: 基于 Vue 3 Composition API 和 Vite 构建
- **响应式设计**: 支持多设备访问，提供优秀的用户体验
- **模块化路由**: 使用 Vue Router 4 实现单页面应用
- **企业级功能**: 包含用户认证、动态管理、通知系统等核心功能

## 🛠 技术栈

- **前端框架**: Vue 3.5.0
- **构建工具**: Vite 5.4.0  
- **路由管理**: Vue Router 4.4.0
- **开发语言**: JavaScript (ES6+)
- **样式**: CSS3 + 响应式设计

## 📁 项目结构

```
zqxl/
├── credit-chain/                 # 主应用目录
│   ├── public/                   # 静态资源
│   │   ├── logo.png             # 项目Logo
│   │   ├── demo.png             # 演示图片
│   │   └── *.svg                # 流程图和图标
│   ├── src/                     # 源码目录
│   │   ├── components/          # 公共组件
│   │   ├── composables/         # 组合式函数
│   │   │   └── auth.js          # 用户认证逻辑
│   │   ├── router/              # 路由配置
│   │   │   └── index.js         # 路由定义
│   │   ├── views/               # 页面组件
│   │   │   ├── Home.vue         # 首页
│   │   │   ├── Lianxin.vue      # 链信页面
│   │   │   ├── Zhongxin.vue     # 众信页面
│   │   │   ├── Login.vue        # 登录页面
│   │   │   ├── Members.vue      # 成员页面
│   │   │   ├── NewsList.vue     # 动态列表
│   │   │   ├── NewsDetail.vue   # 动态详情
│   │   │   ├── NoticesList.vue  # 通知列表
│   │   │   └── NoticeDetail.vue # 通知详情
│   │   ├── App.vue              # 根组件
│   │   ├── main.js              # 应用入口
│   │   └── style.css            # 全局样式
│   ├── index.html               # HTML模板
│   ├── package.json             # 项目配置
│   ├── vite.config.js           # Vite配置
│   └── README.md                # 项目说明
├── .gitignore                   # Git忽略文件
└── README.md                    # 项目总览
```

## 🔧 安装与运行

### 前置要求

- Node.js >= 16.0.0
- npm >= 8.0.0 或 yarn >= 1.22.0

### 安装依赖

```bash
# 进入项目目录
cd credit-chain

# 安装依赖
npm install
# 或使用 yarn
yarn install
```

### 开发环境

```bash
# 启动开发服务器
npm run dev
# 或
yarn dev

# 访问地址: http://localhost:5173
```

### 生产构建

```bash
# 构建生产版本
npm run build
# 或
yarn build

# 预览生产构建
npm run preview
# 或
yarn preview
```

## 🚀 部署流程

### 1. 本地构建

```bash
# 安装依赖
cd credit-chain
npm install

# 生产构建
npm run build
```

### 2. 静态服务器部署

构建完成后，`dist` 目录包含了所有静态文件，可以部署到任何静态服务器：

- **Nginx**: 将 `dist` 目录内容复制到 Nginx 的 `html` 目录
- **Apache**: 将 `dist` 目录内容复制到 Apache 的 `htdocs` 目录
- **CDN**: 上传到阿里云OSS、腾讯云COS等对象存储服务

### 3. 服务器配置示例 (Nginx)

```nginx
server {
    listen 80;
    server_name your-domain.com;
    root /var/www/credit-chain;
    index index.html;

    # 处理Vue Router的history模式
    location / {
        try_files $uri $uri/ /index.html;
    }

    # 静态资源缓存
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
}
```

### 4. 容器化部署 (Docker)

创建 `Dockerfile`:

```dockerfile
# 构建阶段
FROM node:16-alpine AS builder
WORKDIR /app
COPY credit-chain/package*.json ./
RUN npm ci --only=production

COPY credit-chain/ ./
RUN npm run build

# 生产阶段
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

构建和运行:

```bash
# 构建镜像
docker build -t credit-chain .

# 运行容器
docker run -d -p 80:80 credit-chain
```

## 📦 Git 版本控制

### 初始化 Git 仓库

```bash
# 在项目根目录执行
git init
git add .
git commit -m "feat: 初始化众企信链项目"
```

### 关联 GitHub 仓库

```bash
# 添加远程仓库 (替换为你的仓库地址)
git remote add origin https://github.com/your-username/zqxl.git

# 推送到远程仓库
git branch -M main
git push -u origin main
```

### 常用 Git 命令

```bash
# 查看状态
git status

# 添加文件
git add .

# 提交更改
git commit -m "feat: 添加新功能"

# 推送到远程
git push origin main

# 拉取最新代码
git pull origin main

# 创建新分支
git checkout -b feature/new-feature

# 合并分支
git checkout main
git merge feature/new-feature
```

## 🌟 功能模块

### 主要页面

- **首页**: 平台介绍和核心功能展示
- **链信**: 信用链接相关服务
- **众信**: 集体信用管理
- **动态**: 平台新闻和动态更新
- **成员中心**: 用户管理和认证

### 核心功能

- 用户认证系统
- 响应式导航
- 动态内容管理
- 通知系统
- 会员管理

## 🤝 贡献指南

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开一个 Pull Request

## 📄 许可证

本项目采用 MIT 许可证，详见 [LICENSE](LICENSE) 文件。

## 📞 联系方式

- **地址**: 新疆伊犁州霍尔果斯市创新创业中心16楼
- **项目维护**: 众企信链团队

## 🔗 相关链接

- [Vue 3 官方文档](https://v3.vuejs.org/)
- [Vite 官方文档](https://vitejs.dev/)
- [Vue Router 文档](https://router.vuejs.org/)

