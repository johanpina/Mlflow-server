FROM python:3.12-slim

RUN pip install --no-cache-dir \
    mlflow==3.14.0 \
    psycopg2-binary \
    boto3

ENV PORT=5010

CMD mlflow server \
    --backend-store-uri "${BACKEND_STORE_URI:-sqlite:///mlflow.db}" \
    --default-artifact-root "${ARTIFACT_ROOT:-/mlartifacts}" \
    --host 0.0.0.0 --port "${PORT}" \
    --allowed-hosts "${ALLOWED_HOSTS:-*}" \
    --cors-allowed-origins "${CORS_ORIGINS:-*}"