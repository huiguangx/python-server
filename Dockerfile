# 使用官方Python运行时作为基础镜像
FROM python:3.13

# 设置工作目录
WORKDIR /app

# 复制项目文件
COPY . .

# 设置国内 pip 镜像源
RUN pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple

# 安装uv包管理器
RUN pip install uv

# 使用uv安装项目依赖（移除不存在的--production参数）
RUN uv sync

# 暴露端口
EXPOSE 5001

# 创建非root用户
RUN adduser --disabled-password --gecos '' appuser
RUN chown -R appuser:appuser /app
USER appuser

# 设置环境变量
ENV FLASK_APP=app.py

# 启动应用
CMD ["uv", "run", "flask", "run", "--host=0.0.0.0", "--port=5001"]