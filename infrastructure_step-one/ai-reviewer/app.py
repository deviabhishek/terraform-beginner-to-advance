
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

from ai_reviewer import review_terraform
from ai_explainer import explain_findings


app = FastAPI(
    title="Terraform AI Reviewer",
    description="API for reviewing Terraform infrastructure code using Python security rules and Qwen AI",
    version="2.0.0"
)


# Request model
class TerraformReviewRequest(BaseModel):
    terraform_code: str = Field(
        ...,
        min_length=1,
        description="Terraform configuration to review"
    )


# Home endpoint
@app.get("/")
def home():
    return {
        "message": "Terraform AI Reviewer is running",
        "status": "healthy"
    }


# Health check endpoint
@app.get("/health")
def health_check():
    return {
        "status": "OK"
    }


# Terraform security review endpoint
@app.post("/review")
def review_code(request: TerraformReviewRequest):

    try:
        # Step 1: Run Python-based security checks
        findings = review_terraform(request.terraform_code)

        # Step 2: Get AI explanation from Qwen
        try:
            ai_explanation = explain_findings(findings)
            ai_status = "completed"

        except Exception as ai_error:
            ai_explanation = (
                f"AI explanation unavailable: {str(ai_error)}"
            )
            ai_status = "unavailable"

        # Step 3: Return complete review results
        return {
            "status": "completed",
            "total_findings": len(findings),
            "findings": findings,
            "ai_status": ai_status,
            "ai_explanation": ai_explanation
        }

    except Exception as error:
        raise HTTPException(
            status_code=500,
            detail=f"Review failed: {str(error)}"
        )
