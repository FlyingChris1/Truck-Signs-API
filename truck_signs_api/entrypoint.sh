#!/usr/bin/env bash
export PYTHONPATH=/app/truck_signs_api
set -e

echo "Waiting for postgres to connect ..."

while ! nc -z db 5432; do
  sleep 0.1
done

echo "PostgreSQL is active"

python truck_signs_api/manage.py collectstatic --noinput
python truck_signs_api/manage.py migrate
python truck_signs_api/manage.py makemigrations

echo "Postgresql migrations finished"

# Nur Gunicorn starten
gunicorn truck_signs_designs.wsgi:application --bind 0.0.0.0:8000
