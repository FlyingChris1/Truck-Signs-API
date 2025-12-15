FROM python:3.9-slim

# set work directory
WORKDIR /app

# install system dependencies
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
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# install pip requirements
COPY truck_signs_api/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# copy all project files
COPY truck_signs_api/ /app/truck_signs_api/

EXPOSE 8000

# use entrypoint 
ENTRYPOINT ["/app/truck_signs_api/entrypoint.sh"]