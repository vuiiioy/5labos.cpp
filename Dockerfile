FROM python:3.12-slim

WORKDIR /app

COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app/app.py .

RUN groupadd -g 10001 appuser \
    && useradd -u 10001 -g appuser -m appuser \
    && mkdir -p /app/data \
    && chown -R appuser:appuser /app

USER 10001:10001

EXPOSE 8000

CMD ["python", "app.py"]
