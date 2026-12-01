FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=7860

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . .

# Ensure writable permissions for non-root container users (e.g. Hugging Face Spaces UID 1000)
RUN chmod -R 777 /app

# Run bootstrap on startup if needed and start server
EXPOSE 7860

CMD ["sh", "-c", "python bootstrap.py && uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-7860}"]
