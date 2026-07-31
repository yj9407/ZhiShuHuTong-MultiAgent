# ========================
# 智数互通多智能体系统
# ========================
FROM python:3.12-slim

WORKDIR /app

# 先复制依赖文件（缓存层）
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# 复制全部代码
COPY . .

# 创建运行时目录
RUN mkdir -p output updated logs

EXPOSE 8000

CMD ["python", "api/server.py"]
