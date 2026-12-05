

## How to Run This — Cybersecurity and Governance

Follow the fresh VM rebuild instructions in week-7, week-8 and week-9.

The cybersecurity implementation and setup instructions are available in:

- [Runbook](capstone/cybersecurity-governance/RUNBOOK.md)
- [Architecture](capstone/cybersecurity-governance/ARCHITECTURE.md)
- [Control Matrix](capstone/cybersecurity-governance/controls.csv)
- [Risk Register](capstone/cybersecurity-governance/risk-register.md)
- [Governance Policies](capstone/cybersecurity-governance/policies/)

After installing the required tools and deploying the application, run:

    time ./capstone/cybersecurity-governance/collect-evidence.sh

The script creates a timestamped evidence directory.
Review the scan results against the control matrix and risk register.
