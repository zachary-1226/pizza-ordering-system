# 使用官方轻量级 Python 3.9 镜像作为基础镜像
FROM python:3.9-slim

# 设置容器内的环境变量，防止 Python 产生 pyc 字节码文件，并保持终端输出即时刷新
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 设定容器内的全局工作目录
WORKDIR /app

# 安装必要的系统级构建依赖，确保依赖包可顺利编译，并在安装后清理 apt 缓存以减小镜像体积
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 将当前目录下的所有文件（包含隐藏的 .git 文件夹）拷贝到容器的工作目录 /app 下
COPY . /app

# 升级 pip 并根据 requirements.txt 安装 Python 应用依赖，同时清除 pip 缓存
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# 暴露 Django 默认的 8000 端口
EXPOSE 8000

# 默认启动命令：一键进行数据库迁移并启动本地化服务，绑定到 0.0.0.0 确保外部可访问
CMD ["sh", "-c", "python pizza_server.py migrate && python pizza_server.py runserver 0.0.0.0:8000"]
