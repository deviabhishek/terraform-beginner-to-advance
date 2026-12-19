
from fastapi.testclient import TestClient

import app


client = TestClient(app.app)


def test_home_endpoint():
    response = client.get("/")

    assert response.status_code == 200
    assert response.json()["status"] == "healthy"


def test_health_endpoint():
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json()["status"] == "OK"


def test_review_endpoint_with_findings(monkeypatch):
    def mock_explain_findings(findings):
        return "Qwen detected and explained the security risks."

    monkeypatch.setattr(
        app,
        "explain_findings",
        mock_explain_findings
    )

    code = """
    resource "aws_db_instance" "demo" {
        publicly_accessible = true
        storage_encrypted = false
    }
    """

    response = client.post(
        "/review",
        json={"terraform_code": code}
    )

    result = response.json()

    assert response.status_code == 200
    assert result["total_findings"] == 2
    assert result["ai_status"] == "completed"
    assert "Qwen detected" in result["ai_explanation"]


def test_review_endpoint_without_findings(monkeypatch):
    def mock_explain_findings(findings):
        return "No security issues detected."

    monkeypatch.setattr(
        app,
        "explain_findings",
        mock_explain_findings
    )

    code = """
    resource "aws_db_instance" "demo" {
        publicly_accessible = false
        storage_encrypted = true
    }
    """

    response = client.post(
        "/review",
        json={"terraform_code": code}
    )

    result = response.json()

    assert response.status_code == 200
    assert result["total_findings"] == 0
    assert result["ai_status"] == "completed"


def test_review_when_ai_unavailable(monkeypatch):
    def mock_explain_findings(findings):
        raise RuntimeError("Ollama is unavailable")

    monkeypatch.setattr(
        app,
        "explain_findings",
        mock_explain_findings
    )

    code = """
    resource "aws_db_instance" "demo" {
        publicly_accessible = true
    }
    """

    response = client.post(
        "/review",
        json={"terraform_code": code}
    )

    result = response.json()

    assert response.status_code == 200
    assert result["total_findings"] == 1
    assert result["ai_status"] == "unavailable"
    assert "Ollama is unavailable" in result["ai_explanation"]


def test_review_rejects_empty_code():
    response = client.post(
        "/review",
        json={"terraform_code": ""}
    )

    assert response.status_code == 422
