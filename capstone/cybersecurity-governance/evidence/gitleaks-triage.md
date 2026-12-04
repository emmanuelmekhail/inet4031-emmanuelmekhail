# Gitleaks Findings and Triage

Scope: Full Git history.
Scan date: December 4, 2026.

| Finding | Rule | File and line | Commit | Disposition | Explanation |
|---|---|---|---|---|---|
| 1 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/week11-before-scans/lynis-before.log:3755 | 7d7ac6a03cc8679607867bce054464e7ac97b387 | False positive | Lynis host identifier rather than an authentication token |
| 2 | sourcegraph-access-token | capstone/cybersecurity-governance/evidence/week11-before-scans/lynis-before.log:3763 | 7d7ac6a03cc8679607867bce054464e7ac97b387 | False positive | Lynis host identifier rather than an authentication token |
| 3 | generic-api-key | capstone/cybersecurity-governance/evidence/week12-after-scans/trivy-image-after.json:64 | 92810c68670b3a70bbbaa1b6b7a43c8067e74a4d | False positive | Public Python release signing key fingerprint rather than a private credential |
| 4 | generic-api-key | capstone/cybersecurity-governance/evidence/week12-after-scans/trivy-image-after.json:157 | 92810c68670b3a70bbbaa1b6b7a43c8067e74a4d | False positive | Public Python release signing key fingerprint rather than a private credential |
| 5 | generic-api-key | capstone/cybersecurity-governance/evidence/week11-before-scans/trivy-image-before.json:64 | 7d7ac6a03cc8679607867bce054464e7ac97b387 | False positive | Public Python release signing key fingerprint rather than a private credential |
| 6 | generic-api-key | capstone/cybersecurity-governance/evidence/week11-before-scans/trivy-image-before.json:151 | 7d7ac6a03cc8679607867bce054464e7ac97b387 | False positive | Public Python release signing key fingerprint rather than a private credential |

## Summary

- Total findings: 6
- Documented false positives: 6
- Unresolved findings: 0

No secret values are reproduced in this document.

References:
- https://github.com/docker-library/python/blob/master/3.12/slim-bookworm/Dockerfile
- https://github.com/CISOfy/lynis
