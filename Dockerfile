# Nodo 2: Capa de Aplicación / Lógica de Negocio y Acceso a Datos (Django + Gunicorn)
FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/staticfiles && chmod +x /app/docker/app/entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["/app/docker/app/entrypoint.sh"]
