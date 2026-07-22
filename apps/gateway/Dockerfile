FROM python:3.11-slim
WORKDIR /app
COPY . /app
RUN pip install --no-cache-dir Flask==3.0.3
EXPOSE 8000
CMD ["python", "app.py"]
