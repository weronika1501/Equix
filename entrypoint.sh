#!/bin/bash

# Wait for PostgreSQL to be ready
echo "Waiting for PostgreSQL..."
while ! pg_isready -h db -p 5432 -U equix_user > /dev/null 2>&1; do
  sleep 1
done
echo "PostgreSQL started"

# Run migrations
echo "Running migrations..."
python manage.py migrate --noinput

# Create superuser if doesn't exist
echo "Creating superuser if needed..."
python manage.py shell << END
from horses.models import CustomUser
import os

username = os.getenv('DJANGO_SUPERUSER_USERNAME', 'admin')
email = os.getenv('DJANGO_SUPERUSER_EMAIL', 'admin@equix.pl')
password = os.getenv('DJANGO_SUPERUSER_PASSWORD', 'admin123')

if not CustomUser.objects.filter(username=username).exists():
    CustomUser.objects.create_superuser(
        username=username,
        email=email,
        password=password,
        role='admin'
    )
    print(f'Superuser {username} created successfully!')
else:
    print(f'Superuser {username} already exists.')
END

# Collect static files
echo "Collecting static files..."
python manage.py collectstatic --noinput

# Start server
echo "Starting Django server..."
exec python manage.py runserver 0.0.0.0:8000
