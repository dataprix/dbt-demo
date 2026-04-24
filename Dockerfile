FROM python:3.11-slim

WORKDIR /usr/app/dbt

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /root/.dbt && cp profiles.yml /root/.dbt/profiles.yml

CMD ["sh", "-c", "dbt deps && dbt seed && dbt run && dbt test && dbt docs generate && echo '=== Pipeline completado con exito ===' && dbt docs serve --host 0.0.0.0 --port 8080"]
