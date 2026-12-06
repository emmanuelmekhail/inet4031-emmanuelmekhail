# Fresh VM Rebuild Gap Log

## Rebuild Environment

- Hostname: emanvm-rebuild
- Operating system: Ubuntu 26.04.1 LTS
- Source: GitHub master commit 03ef9eb
- Rebuild date: December 6, 2026 (UTC)

## Verification Checklist

- [x] Fresh VirtualBox VM created
- [x] Repository cloned
- [x] Required tools installed
- [x] Web image v3 built and imported
- [x] OpenTofu variables configured
- [x] Application and monitoring deployed
- [x] Application health verified
- [x] Evidence collection script completed
- [x] RBAC and NetworkPolicy verified
- [x] Backup and deployment schedules recreated
- [x] Original database backup restored

## Gap Log

| Problem | Resolution |
|---|---|
| kubectl attempted to read a root-owned configuration file | Copied the configuration into the user's private .kube directory and exported KUBECONFIG |
| Docker socket permission denied | Refreshed Docker group membership |
| OpenTofu rejected placeholder database variables | Populated all four required private configuration variables |
| Trivy vulnerability database was not cached | Downloaded the database before measuring evidence collection |

## Rebuild Results

- All application and monitoring pods healthy.
- Application health endpoint returned status ok.
- 47 HIGH vulnerabilities and zero CRITICAL vulnerabilities.
- 36 Gitleaks findings verified as false positives.
- Zero unresolved secret findings.
- Eight RBAC checks matched predictions.
- Authorized database access allowed and two unauthorized connections blocked.
- Evidence collection completed in 22 seconds with zero execution failures.

The original VM was retained throughout the rebuild.

Evidence is available in evidence/2026-12-06-004504/
and the rebuild verification files.
