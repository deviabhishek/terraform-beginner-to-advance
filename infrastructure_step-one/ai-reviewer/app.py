
from fastapi import FastAPI

app = FastAPI(
    title="Terraform AI Reviewer",
    description="API for reviewing Terraform infrastructure code",
    version="1.0.0"
)


@app.get("/")
def home():
    return {
        "message": "Terraform AI Reviewer is running",
        "status": "healthy"
    }


@app.get("/health")
def health_check():
    return {"status": "OK"}
