# Pizza Ordering System

一个由 Zachary 个人重塑的、用于内部测试的本地披萨订单管理系统。

## 如何运行

```bash
# 1. 安装项目所需依赖
pip install -r requirements.txt

# 2. 进行数据库迁移
python pizza_server.py makemigrations
python pizza_server.py migrate

# 3. 启动本地服务
python pizza_server.py runserver
```
