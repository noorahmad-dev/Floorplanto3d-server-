FROM python:3.9-slim

WORKDIR /app

# Keep Python quiet about .pyc files and enable unbuffered output
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Install system deps required by some scientific packages, upgrade pip, and install python deps
COPY requirements.txt .
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential gcc libglib2.0-0 git \
    && pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && apt-get purge -y --auto-remove build-essential gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy the rest of the application
COPY . .

# Hugging Face Spaces routes traffic to port 7860 by default
ENV PORT=7860
EXPOSE 7860

# Start the Flask app (file: application.py, variable: application)
CMD ["gunicorn", "application:application", "-b", "0.0.0.0:7860", "--workers", "1"]
