
import re


def review_terraform(terraform_code: str) -> list[dict]:
    """
    Perform basic security checks on Terraform source code.
    Returns a list of detected security findings.
    """

    findings = []

    security_rules = [
        {
            "rule": "AWS_S3_PUBLIC_ACCESS",
            "pattern": r"(?i)acl\s*=\s*[\"']public-read[\"']",
            "severity": "HIGH",
            "message": "S3 bucket may allow public read access.",
            "recommendation": "Use private access and enable S3 Block Public Access."
        },
        {
            "rule": "AWS_OPEN_SECURITY_GROUP",
            "pattern": r"(?i)cidr_blocks\s*=\s*\[[^\]]*[\"']0\.0\.0\.0/0[\"']",
            "severity": "HIGH",
            "message": "Security group ingress may be open to the entire internet.",
            "recommendation": "Restrict ingress to trusted IP addresses."
        },
        {
            "rule": "AWS_RDS_PUBLIC_ACCESS",
            "pattern": r"(?i)publicly_accessible\s*=\s*true",
            "severity": "HIGH",
            "message": "RDS may be publicly accessible.",
            "recommendation": "Set publicly_accessible = false unless public access is explicitly required."
        },
        {
            "rule": "AWS_RDS_ENCRYPTION_DISABLED",
            "pattern": r"(?i)storage_encrypted\s*=\s*false",
            "severity": "MEDIUM",
            "message": "RDS storage encryption is explicitly disabled.",
            "recommendation": "Enable storage encryption with storage_encrypted = true."
        }
    ]

    for rule in security_rules:
        for match in re.finditer(rule["pattern"], terraform_code):
            line_number = terraform_code.count("\n", 0, match.start()) + 1

            findings.append({
                "rule": rule["rule"],
                "severity": rule["severity"],
                "message": rule["message"],
                "line": line_number,
                "recommendation": rule["recommendation"]
            })

    return findings
