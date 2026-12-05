# Cybersecurity and Governance Architecture

## Environment

- Ubuntu VirtualBox VM
- Single-node k3s Kubernetes cluster
- OpenTofu infrastructure
- Flask web application
- PostgreSQL database
- Prometheus monitoring
- GitHub Actions deployment and security checks

## Architecture Diagram

```mermaid
flowchart TD
    GitHub[GitHub Repository] --> CI[Deploy Gate]
    CI --> Tofu[OpenTofu Deployment]
    subgraph VM[Ubuntu VirtualBox VM]
        Tofu --> K3s[k3s Cluster]
        K3s --> Web[Flask Web v3]
        K3s --> DB[PostgreSQL 16]
        Web -->|TCP 5432| DB
        Exporter[Database Exporter] --> DB
        Prom[Prometheus] --> Exporter
        Scanners[Security Scanners] --> Evidence[Timestamped Evidence]
        Evidence --> Governance[Control Matrix and Risk Register]
    end
```

## Security Controls

- Dedicated web ServiceAccount with token automount disabled.
- Non-root web and database application containers.
- CPU and memory requests and limits.
- Privilege escalation disabled.
- Database ingress restricted through db-clients NetworkPolicy.
- Secrets supplied through Kubernetes Secret references.
- Pull requests and passing CI checks required for deployment.

## Governance

Trivy, Gitleaks, Checkov and kube-score generate repeatable
security evidence. Findings are mapped to the control matrix,
risk register and governance policies.

The temporary database AppArmor exception is documented in
evidence/apparmor-exception.md.
