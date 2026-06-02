FROM python:3.11-slim
WORKDIR /app
RUN apt-get update && apt-get install -y libpq-dev gcc && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN python manage.py makemigrations core

# Gunicorn automatically loads gunicorn.conf.py parameters from the directory root
CMD ["sh", "-c", "python manage.py migrate && gunicorn school_portal.wsgi"]
