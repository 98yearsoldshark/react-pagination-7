# Dockerfile 部署方案

> 更新时间: 2025-05-13

本文档提供了项目的后端服务 Dockerfile 配置，方便进行容器化部署。

## Dockerfile 内容

```dockerfile
# 使用官方 Node.js 22 Alpine Linux 镜像作为基础镜像
# Alpine Linux 是一个轻量级的发行版，非常适合容器化
FROM node:22-alpine

# 设置工作目录
WORKDIR /app

# 拷贝后端项目的 package.json 和 package-lock.json (如果存在)
# 分开拷贝 package 文件可以利用 Docker 的缓存机制
# 只有当这些文件发生变化时，才会重新执行 npm install
COPY backend/package*.json ./backend/

# 进入后端目录并安装生产环境依赖
# --production 标志确保只安装 dependencies 中的包，不安装 devDependencies
RUN cd backend && npm install --production

# 拷贝整个后端项目的源代码到工作目录下的 backend 文件夹
COPY backend/ ./backend/

# 暴露应用程序使用的端口
# 学生端服务: 3001
# 教师端服务: 3002
# 社区服务: 3003
EXPOSE 3001 3002 3003

# 定义容器启动时执行的命令
# 使用 backend/start-servers.js 脚本来启动所有服务
# 这个脚本已经处理了分别启动学生端、教师端和社区服务
CMD ["node", "backend/start-servers.js"]
```

## 构建 Docker 镜像

在包含此 Dockerfile 的项目根目录下，运行以下命令来构建镜像：

```bash
 docker build -t your-project-backend:latest .
```

将 `your-project-backend` 替换为你希望的镜像名称。

## 运行 Docker 容器

构建成功后，可以使用以下命令运行容器：

```bash
docker run -d -p 3001:3001 -p 3002:3002 -p 3003:3003 --name your-project-container your-project-backend:latest
```

这将在后台启动容器，并将容器内的端口 3001, 3002, 3003 分别映射到主机的对应端口。

## 注意事项

- **.dockerignore 文件**: 建议在项目根目录创建一个 `.dockerignore` 文件，以排除不需要拷贝到 Docker 镜像中的文件和目录（例如 `node_modules`, `.git`, `*.log`, 本地配置文件等），这样可以减小镜像体积并加快构建速度。
  示例 `.dockerignore` 内容：
  ```
  node_modules
  backend/node_modules
  npm-debug.log
  *.log
  .DS_Store
  .git
  .gitignore
  README.md
  # 其他不需要包含的文件或目录
  ```
- **环境变量**: 如果你的应用依赖环境变量（例如数据库连接字符串、API密钥等），建议在运行容器时通过 `-e` 参数传递，或者使用 Docker Compose 文件进行管理。
- **多阶段构建**: 对于前端应用，通常会使用多阶段构建（multi-stage builds）来优化生产镜像。一个阶段用于构建静态资源，另一个阶段使用轻量级服务器（如 Nginx）来托管这些资源。本文档中的 Dockerfile 主要针对后端服务。 