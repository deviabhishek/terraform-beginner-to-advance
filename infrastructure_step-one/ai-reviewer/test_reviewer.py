
from ai_reviewer import review_terraform


def test_public_rds_detection():
    code = """
    resource "aws_db_instance" "demo" {
        publicly_accessible = true
    }
    """

    findings = review_terraform(code)

    assert len(findings) == 1
    assert findings[0]["rule"] == "AWS_RDS_PUBLIC_ACCESS"


def test_rds_encryption_detection():
    code = """
    resource "aws_db_instance" "demo" {
        storage_encrypted = false
    }
    """

    findings = review_terraform(code)

    assert len(findings) == 1
    assert findings[0]["rule"] == "AWS_RDS_ENCRYPTION_DISABLED"


def test_secure_configuration():
    code = """
    resource "aws_db_instance" "demo" {
        publicly_accessible = false
        storage_encrypted = true
    }
    """

    findings = review_terraform(code)

    assert len(findings) == 0
