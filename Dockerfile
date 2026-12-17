# One image that runs the same on a laptop and on AWS Lambda.

# Stage 1: install the Python packages
FROM python:3.13-slim AS build
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: the small runtime image
FROM python:3.13-slim

# Lambda Web Adapter: turns Lambda events into normal HTTP requests on port 8080.
# Outside Lambda it does nothing.
COPY --from=public.ecr.aws/awsguru/aws-lambda-adapter:1.1.0 /lambda-adapter /opt/extensions/lambda-adapter

ARG GIT_SHA=dev
ENV GIT_SHA=${GIT_SHA} \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8080 \
    AWS_LWA_READINESS_CHECK_PATH=/health

WORKDIR /app
COPY --from=build /install /usr/local
COPY app/ ./app/

# Never run as root
RUN useradd --create-home --uid 10001 appuser
USER appuser

EXPOSE 8080
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "1", "--worker-tmp-dir", "/tmp", "app.main:app"]