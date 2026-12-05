# Final Gitleaks Triage

Scan date: December 5, 2026

Original findings: see gitleaks-triage.md.

| Finding | Rule | File and line | Disposition | Explanation |
|---|---|---|---|---|
| 1 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:8 | False positive | Git commit identifier in scanner metadata |
| 2 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:17 | False positive | Git commit identifier in scanner metadata |
| 3 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:26 | False positive | Git commit identifier in scanner metadata |
| 4 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:35 | False positive | Git commit identifier in scanner metadata |
| 5 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:44 | False positive | Git commit identifier in scanner metadata |
| 6 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-report.json:53 | False positive | Git commit identifier in scanner metadata |
| 7 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:8 | False positive | Git commit identifier in previous triage record |
| 8 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:9 | False positive | Git commit identifier in previous triage record |
| 9 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:10 | False positive | Git commit identifier in previous triage record |
| 10 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:11 | False positive | Git commit identifier in previous triage record |
| 11 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:12 | False positive | Git commit identifier in previous triage record |
| 12 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/gitleaks-triage.md:13 | False positive | Git commit identifier in previous triage record |
| 13 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/week11-before-scans/lynis-before.log:3755 | False positive | Previously verified in original triage |
| 14 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/week11-before-scans/lynis-before.log:3763 | False positive | Previously verified in original triage |
| 15 | generic-api-key | capstone/cybersecurity-governance/evidence/week12-after-scans/trivy-image-after.json:64 | False positive | Previously verified in original triage |
| 16 | generic-api-key | capstone/cybersecurity-governance/evidence/week12-after-scans/trivy-image-after.json:157 | False positive | Previously verified in original triage |
| 17 | generic-api-key | capstone/cybersecurity-governance/evidence/week11-before-scans/trivy-image-before.json:64 | False positive | Previously verified in original triage |
| 18 | generic-api-key | capstone/cybersecurity-governance/evidence/week11-before-scans/trivy-image-before.json:151 | False positive | Previously verified in original triage |

- Total findings: 18
- Documented false positives: 18
- Unresolved findings: 0

No secret values are reproduced.
