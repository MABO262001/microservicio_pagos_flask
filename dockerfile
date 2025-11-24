# ========= ETAPA 1: BUILDER =========
FROM python:3.13-slim AS builder

WORKDIR /usr/src/app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# ========= ETAPA 2: RUNTIME =========
FROM python:3.13-slim AS runtime

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app /usr/src/app

EXPOSE 5000

CMD ["python", "app.py"]
