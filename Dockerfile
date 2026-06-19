FROM python:3.12-slim
RUN pip install --no-cache-dir mlflow==3.14.0 google-cloud-storage

ENV PORT=8080

CMD mlflow server \
    --backend-store-uri "${BACKEND_STORE_URI:-sqlite:////mnt/mlflow/mlflow.db}" \
    --serve-artifacts \
    --artifacts-destination "${ARTIFACT_ROOT}" \
    --host 0.0.0.0 --port "${PORT}" \
    --workers 1 \
    --allowed-hosts "${ALLOWED_HOSTS:-*}" \
    --cors-allowed-origins "${CORS_ORIGINS:-*}"