FROM python:3.11-slim
WORKDIR /app
RUN apt-get update && apt-get install -y libpq-dev gcc && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

# Generate migration files INSIDE the image layers
RUN python manage.py makemigrations core

# Run migrations against Postgres at startup, then launch
CMD ["sh", "-c", "python manage.py migrate && gunicorn school_portal.wsgi:0.0.0.0 --bind 0.0.0.0:8000"]
