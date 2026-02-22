FROM python:3.9-slim
ENV TZ=Asia/Shanghai
WORKDIR /app
# 单独抽离并缓存安装依赖环节
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# 运行脚本，使用 -u 参数使日志实时输出
CMD ["python", "-u", "catch_magic.py"]
