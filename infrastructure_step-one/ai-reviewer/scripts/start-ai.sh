
#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

echo "Starting Terraform AI Reviewer..."

echo "Checking Docker..."
docker info >/dev/null

echo "Starting AI Reviewer with Docker Compose..."
docker compose up -d --build

echo "Container status:"
docker compose ps

echo "API documentation: http://localhost:8001/docs"
echo "Health endpoint: http://localhost:8001/health"
