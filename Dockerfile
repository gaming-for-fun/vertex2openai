# Docker Official Image from Amazon ECR Public avoids Docker Hub resolution failures.
FROM public.ecr.aws/docker/library/python:3.11-slim

WORKDIR /app

# Install dependencies
COPY app/requirements.txt .
ARG PIP_INDEX_URL=https://pypi.org/simple
RUN pip cache purge && pip install --no-cache-dir --index-url "$PIP_INDEX_URL" -r requirements.txt

# Copy application code and local model fallback
COPY app/ .
COPY vertexModels.json .

# Expose the port
EXPOSE 7860

# Command to run the application
# Run the FastAPI service on the container port
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]
