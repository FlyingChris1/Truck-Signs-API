FROM python:3.9-slim AS build

WORKDIR /app


# System Dependencies zuerst
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    python3-dev \
    libffi-dev \
    libssl-dev \
    libpq-dev \
    zlib1g-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && rm -rf /var/lib/apt/lists/*

# pip requirements installieren
COPY truck_signs_api/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY truck_signs_api/truck_signs_designs/settings/.env /app/.env

# Rest des Codes
COPY . .

CMD ["python", "truck_signs_api/manage.py", "runserver", "0.0.0.0:80"]