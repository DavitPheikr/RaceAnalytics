# syntax=docker/dockerfile:1.7

# ==========================================================
# RaceAnalytics unified Dockerfile
# Targets:
#   - backend
#   - frontend
# ==========================================================

# ---------- Backend target (Django API) ----------
FROM python:3.11-slim AS backend

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DEBIAN_FRONTEND=noninteractive
SHELL ["/bin/bash", "-c"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip setuptools wheel

COPY backend/requirements.txt /tmp/backend-requirements.txt
RUN pip install --no-cache-dir -r /tmp/backend-requirements.txt

WORKDIR /workspace/backend
COPY backend /workspace/backend

EXPOSE 8000

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]


# ---------- Frontend target (Vite + React) ----------
FROM node:20-bookworm-slim AS frontend

WORKDIR /workspace/frontend

COPY frontend/package*.json ./
RUN npm ci

COPY frontend /workspace/frontend

EXPOSE 8080
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "8080"]


