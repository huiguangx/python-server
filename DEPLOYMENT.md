# Docker 部署指南

本指南将帮助您使用 Docker 将 News Things 后端服务部署到服务器。

## 目录结构

```
py-backend/
├── app.py              # Flask 应用入口
├── Dockerfile          # Docker 镜像构建文件
├── docker-compose.yml  # Docker Compose 编排文件
├── .dockerignore       # Docker 忽略文件
├── static/             # 静态文件目录
└── ...                 # 其他项目文件
```

## 部署方式

### 使用 Docker Compose（推荐）

1. 确保服务器已安装 Docker 和 Docker Compose

2. 将整个项目目录复制到服务器：
   ```bash
   scp -r py-backend/ user@your-server:/path/to/deployment/
   ```

3. 在项目目录下执行以下命令启动服务：
   ```bash
   cd py-backend
   docker-compose up -d
   ```

4. 访问应用：
   - 应用将在端口 80 上提供服务
   - 直接访问 `http://your-server` 即可看到主页

## 配置说明

### 环境变量

可以通过设置以下环境变量来自定义应用行为：

- `FLASK_HOST`: Flask 应用监听的主机地址（默认: 0.0.0.0）
- `FLASK_PORT`: Flask 应用监听的端口（默认: 5001）
- `FLASK_DEBUG`: 是否开启调试模式（默认: False）
- `FLASK_ENV`: 环境标识（在 docker-compose.yml 中设置为 production）

## 日常维护

### 查看日志

```bash
# 查看 Docker Compose 服务日志
docker-compose logs -f

# 查看特定服务日志
docker-compose logs -f news-things-backend
```

### 更新应用

1. 拉取最新的代码：
   ```bash
   git pull origin main  # 或相应分支
   ```

2. 重新构建并重启服务：
   ```bash
   docker-compose down
   docker-compose up --build -d
   ```

## 故障排除

### 常见问题

1. **端口冲突**
   - 修改 [docker-compose.yml](file:///c%3A/work_project/news_things/py-backend/docker-compose.yml) 中的端口映射部分
   - 确保服务器上的 80 端口未被占用

2. **权限问题**
   - 确保 Docker 已正确安装并运行
   - 在 Linux 上可能需要使用 `sudo` 运行 Docker 命令

3. **无法访问应用**
   - 检查防火墙设置是否允许 80 端口
   - 确认容器正在运行：`docker-compose ps`

### 检查服务状态

```bash
# 查看运行中的容器
docker-compose ps

# 进入容器内部调试
docker-compose exec news-things-backend sh
```