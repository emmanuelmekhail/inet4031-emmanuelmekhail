# Cybersecurity and Governance Runbook

## Setup

Follow the fresh VM instructions in week-7, week-8 and
week-9 to install and configure Docker, k3s, OpenTofu,
Helm, kubectl and GitHub CLI.

Install Trivy, Gitleaks, kube-score and jq using the
course installation instructions.

Reference TOOL-VERSIONS.txt for installed tool versions.

    python3 -m venv ~/cybersecurity-governance-venv
    ~/cybersecurity-governance-venv/bin/pip install -r capstone/cybersecurity-governance/requirements.txt

## Build and Import the Image

    docker build --network host -t week-4-web:v3 week-4/app
    docker save week-4-web:v3 | sudo k3s ctr images import -

Configure private OpenTofu variables using the example
configuration in week-5. Never commit credentials or state files.

## Deploy

    ./week-7/deploy.sh
    kubectl get pods
    kubectl get pods -n monitoring

Wait for the GitHub Deploy gate to pass before deploying.

## Verify Application Health

    curl -fsS http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health

Expected response: {"status":"ok"}

## Collect Evidence

    time ./capstone/cybersecurity-governance/collect-evidence.sh

Expected: timestamped evidence directory, zero execution
failures and runtime under 300 seconds.

Scanner findings must be reviewed separately from execution
failures. Lynis is optional and disabled by default.

## Access Verification

    kubectl auth can-i get secrets --as=system:serviceaccount:default:web
    kubectl get networkpolicy db-clients

The web ServiceAccount must be denied access to secrets.
Database access is restricted to authorized pod labels.

## Troubleshooting

    kubectl get pods
    kubectl logs deployment/db -c db --tail=50
    kubectl logs deployment/web --tail=50
    kubectl exec deployment/db -c db -- pg_isready

Do not delete the database persistent volume to fix startup
problems.

See evidence/apparmor-exception.md for the temporary database
compatibility exception.

Make persistent infrastructure changes through OpenTofu,
pull requests and the deployment script.

## Governance Review

Review the control matrix, risk register and policies after
each evidence collection run.

Investigate new findings and document their treatment.
Accepted risks require documented owner approval.

## Fresh VM Rebuild Lessons

After installing Docker, refresh the user's Docker group membership.

After installing k3s, copy its kubeconfig to ~/.kube/config with
permissions of 600 and export KUBECONFIG="$HOME/.kube/config".

Populate all four variables in terraform.tfvars: postgres_user,
postgres_password, postgres_db and flask_secret_key. Replace every
placeholder with an appropriate value and keep the file private.

Download the initial Trivy vulnerability database before measuring
the evidence collection runtime:

    trivy image --download-db-only

See REBUILD-GAPS.md for the verified rebuild results.
