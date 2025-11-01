# Use official python base image
FROM python:3.11-slim AS build

WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ /app

# Production image (smaller)
FROM python:3.11-slim
WORKDIR /app
COPY --from=build /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=build /app /app

ENV FLASK_ENV=production
EXPOSE 5000
CMD ["python", "app.py"]
