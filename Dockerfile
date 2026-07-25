FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    FASTEMBED_CACHE_PATH=/opt/fastembed_cache

WORKDIR /app

COPY requirements.lock.txt .
RUN pip install --no-cache-dir -r requirements.lock.txt

RUN python -c "from fastembed import TextEmbedding; \
    TextEmbedding('sentence-transformers/all-MiniLM-L6-v2', cache_dir='/opt/fastembed_cache')"

COPY . .

RUN python -m app.generate_thinking_audio || echo "thinking audio skipped"

CMD uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-10000}