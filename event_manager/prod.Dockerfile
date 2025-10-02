# Use Python slim image
FROM python:3.10-slim

WORKDIR /app

# Copy requirements and install
COPY requirements.txt .
RUN pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend code
COPY . .

# Create static folder (to avoid collectstatic error)
RUN mkdir -p /app/staticfiles

# Collect static files (optional, skip for quick test)
# RUN python manage.py collectstatic --noinput

# Run Django server (temporary for practice)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

# For production with gunicorn, uncomment below
# CMD ["gunicorn", "event_manager.wsgi:application", "--bind", "0.0.0.0:8000"]
