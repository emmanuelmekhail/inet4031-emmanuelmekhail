# Cybersecurity Risk Register

Platform: Harborlight Logistics Statustracker
Assessment date: December 4, 2026

Likelihood and impact are scored from 1 to 5.
Risk score = likelihood multiplied by impact.

These scores are assessment estimates. Risk acceptance decisions are proposed for the Harborlight stakeholders.

| ID | Risk | Likelihood | Impact | Score | Owner | Treatment |
|---|---|---:|---:|---:|---|---|
| R-01 | Remaining HIGH vulnerabilities in the web base image | 3 | 4 | 12 | Sam Whitfield | Accept temporarily where no fix exists. Rescan regularly and patch when updates become available. |
| R-02 | No namespace-wide default-deny NetworkPolicy | 3 | 4 | 12 | Sam Whitfield | Accept temporarily. Maintain database ingress restrictions and evaluate broader network isolation. |
| R-03 | Database access is based on pod labels that another workload could copy | 3 | 4 | 12 | Sam Whitfield | Restrict workload creation permissions and review NetworkPolicy design. |
| R-04 | Database ServiceAccount token is automatically mounted | 2 | 3 | 6 | Sam Whitfield | Evaluate disabling automatic token mounting. |
| R-05 | Database initialization container runs as root to prepare volume permissions | 2 | 4 | 8 | Sam Whitfield | Accept temporarily. Limit its purpose and resources and prohibit privilege escalation. |
| R-06 | Web and database containers have writable root filesystems | 3 | 3 | 9 | Sam Whitfield | Evaluate read-only filesystems while preserving application functionality. |
| R-07 | Prometheus persistence is disabled | 3 | 3 | 9 | Marcus Reyes | Accept temporarily due to project resource limitations. Export required monitoring evidence. |
| R-08 | Flask uses its development web server | 3 | 3 | 9 | Sam Whitfield | Evaluate a production WSGI server before production use. |
| R-09 | Public repository evidence may contain system identifiers or sensitive metadata | 2 | 4 | 8 | Elena Brandt | Review evidence and redact sensitive information before committing. |
| R-10 | New vulnerabilities may appear after the current scan | 4 | 4 | 16 | Sam Whitfield | Run recurring scans and review newly published findings. |
| R-11 | Temporary loss of PostgreSQL AppArmor confinement | 3 | 4 | 12 | Sam Whitfield | Proposed temporary acceptance. Remove exception when patched K3s runtime becomes available. |

## Accepted Risk Review

The remaining image vulnerabilities and current network isolation limitations should be reviewed by Elena Brandt, with technical input from Sam Whitfield. Marcus Reyes should approve decisions that affect organizational risk or resources.

Acceptance is proposed for this sprint and does not represent permanent approval.

## Vulnerability Evidence

The combined HIGH and CRITICAL findings decreased from 48 to 47.
The after scan contains zero CRITICAL vulnerabilities.

Evidence:
- evidence/week11-before-scans/trivy-image-before.json
- evidence/week12-after-scans/trivy-image-after.json
- evidence/week12-after-scans/image-scan-comparison.json

## Review

Review the register weekly during the sprint and whenever new security findings are identified.
]633;E;echo;08556785-86af-4317-896f-b2aab2aef5b6]633;C
## R-01: Remaining Image Vulnerabilities

| CVE | Package | Severity | Status | Available fix |
|---|---|---|---|---|
| CVE-2026-76642 | bsdutils | HIGH | affected | None listed |
| CVE-2026-78408 | bsdutils | HIGH | affected | None listed |
| CVE-2026-78409 | bsdutils | HIGH | affected | None listed |
| CVE-2026-78410 | bsdutils | HIGH | affected | None listed |
| CVE-2026-54369 | libacl1 | HIGH | affected | None listed |
| CVE-2026-76642 | libblkid1 | HIGH | affected | None listed |
| CVE-2026-78408 | libblkid1 | HIGH | affected | None listed |
| CVE-2026-78409 | libblkid1 | HIGH | affected | None listed |
| CVE-2026-78410 | libblkid1 | HIGH | affected | None listed |
| CVE-2026-76642 | liblastlog2-2 | HIGH | affected | None listed |
| CVE-2026-78408 | liblastlog2-2 | HIGH | affected | None listed |
| CVE-2026-78409 | liblastlog2-2 | HIGH | affected | None listed |
| CVE-2026-78410 | liblastlog2-2 | HIGH | affected | None listed |
| CVE-2026-76642 | libmount1 | HIGH | affected | None listed |
| CVE-2026-78408 | libmount1 | HIGH | affected | None listed |
| CVE-2026-78409 | libmount1 | HIGH | affected | None listed |
| CVE-2026-78410 | libmount1 | HIGH | affected | None listed |
| CVE-2025-69720 | libncursesw6 | HIGH | affected | None listed |
| CVE-2026-76642 | libsmartcols1 | HIGH | affected | None listed |
| CVE-2026-78408 | libsmartcols1 | HIGH | affected | None listed |
| CVE-2026-78409 | libsmartcols1 | HIGH | affected | None listed |
| CVE-2026-78410 | libsmartcols1 | HIGH | affected | None listed |
| CVE-2026-119373 | libsqlite3-0 | HIGH | affected | None listed |
| CVE-2026-119374 | libsqlite3-0 | HIGH | affected | None listed |
| CVE-2026-119379 | libsqlite3-0 | HIGH | affected | None listed |
| CVE-2026-16742 | libsystemd0 | HIGH | affected | None listed |
| CVE-2025-69720 | libtinfo6 | HIGH | affected | None listed |
| CVE-2026-16742 | libudev1 | HIGH | affected | None listed |
| CVE-2026-76642 | libuuid1 | HIGH | affected | None listed |
| CVE-2026-78408 | libuuid1 | HIGH | affected | None listed |
| CVE-2026-78409 | libuuid1 | HIGH | affected | None listed |
| CVE-2026-78410 | libuuid1 | HIGH | affected | None listed |
| CVE-2026-76642 | login | HIGH | affected | None listed |
| CVE-2026-78408 | login | HIGH | affected | None listed |
| CVE-2026-78409 | login | HIGH | affected | None listed |
| CVE-2026-78410 | login | HIGH | affected | None listed |
| CVE-2026-76642 | mount | HIGH | affected | None listed |
| CVE-2026-78408 | mount | HIGH | affected | None listed |
| CVE-2026-78409 | mount | HIGH | affected | None listed |
| CVE-2026-78410 | mount | HIGH | affected | None listed |
| CVE-2025-69720 | ncurses-base | HIGH | affected | None listed |
| CVE-2025-69720 | ncurses-bin | HIGH | affected | None listed |
| CVE-2026-9538 | perl-base | HIGH | fix_deferred | None listed |
| CVE-2026-76642 | util-linux | HIGH | affected | None listed |
| CVE-2026-78408 | util-linux | HIGH | affected | None listed |
| CVE-2026-78409 | util-linux | HIGH | affected | None listed |
| CVE-2026-78410 | util-linux | HIGH | affected | None listed |
