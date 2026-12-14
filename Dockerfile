FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    APP_ENV=production

WORKDIR /app

COPY ["Ai meeting/AI-Meeting-Lecture-Summarizer", "/app"]

RUN pip install --no-cache-dir -r src/backend/requirements.txt

EXPOSE 8000

CMD ["sh", "-c", "cd src/backend && uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}"]
