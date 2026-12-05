#!/usr/bin/env bash

set -uo pipefail
umask 077

cd "$(git rev-parse --show-toplevel)" || exit 1

BASE=capstone/cybersecurity-governance
OUT="$BASE/evidence/$(date +%Y-%m-%d-%H%M%S)"
TMP=$(mktemp -d)
mkdir -p "$OUT"

START=$SECONDS
FAILURES=0

printf "Scan\tExit code\tExecution status\n" > "$OUT/scan-status.tsv"

run_scan() {
    local name="$1"
    local allowed="$2"
    shift 2

    local remaining=$((285 - (SECONDS - START)))

    echo "Running $name..."

    if [ "$remaining" -le 0 ]; then
        rc=124
    else
        timeout --kill-after=3s "${remaining}s" "$@" \
            > "$TMP/$name.stdout" \
            2> "$TMP/$name.stderr"
        rc=$?
    fi

    if [[ " $allowed " == *" $rc "* ]]; then
        status="COMPLETED"
    else
        status="ERROR"
        ((FAILURES+=1))
    fi

    printf "%s\t%s\t%s\n" "$name" "$rc" "$status" \
        >> "$OUT/scan-status.tsv"

    echo "$name: $status (exit $rc)"
}

sanitize_trivy() {
    jq -e '{
      SchemaVersion,
      ArtifactName,
      ArtifactType,
      Results: [
        .Results[]? | {
          Target,
          Class,
          Type,
          Vulnerabilities: [
            .Vulnerabilities[]? | {
              VulnerabilityID,
              PkgName,
              InstalledVersion,
              FixedVersion,
              Severity,
              Status
            }
          ],
          Misconfigurations: [
            .Misconfigurations[]? | {
              ID,
              Title,
              Severity,
              Status
            }
          ],
          Secrets: [
            .Secrets[]? | {
              RuleID,
              Title,
              Severity,
              StartLine,
              EndLine
            }
          ]
        }
      ]
    }' "$1" > "$2" || ((FAILURES+=1))
}

{
    date -Iseconds
    git rev-parse HEAD
    kubectl get nodes
    kubectl get pods
    kubectl get pods -n monitoring
    kubectl get networkpolicy
    kubectl get deployment web -o custom-columns='NAME:.metadata.name,IMAGE:.spec.template.spec.containers[0].image,SA:.spec.template.spec.serviceAccountName'
} > "$OUT/environment.txt" 2>&1

IMAGE=$(kubectl get deployment web \
    -o jsonpath='{.spec.template.spec.containers[0].image}')

run_scan trivy-image "0" trivy image \
    --scanners vuln \
    --format json \
    --output "$TMP/trivy-image.json" \
    "$IMAGE"

sanitize_trivy "$TMP/trivy-image.json" \
    "$OUT/trivy-image.json"

run_scan trivy-config "0" trivy config \
    --skip-dirs week-5/.terraform \
    --format json \
    --output "$TMP/trivy-config.json" \
    week-5

sanitize_trivy "$TMP/trivy-config.json" \
    "$OUT/trivy-config.json"

run_scan trivy-fs "0" trivy fs \
    --scanners vuln,misconfig,secret \
    --skip-dirs .git \
    --skip-dirs "$BASE/evidence" \
    --skip-dirs week-5/.terraform \
    --skip-files "week-5/terraform.tfstate*" \
    --format json \
    --output "$TMP/trivy-fs.json" \
    .

sanitize_trivy "$TMP/trivy-fs.json" \
    "$OUT/trivy-fs.json"

run_scan gitleaks "0 42" gitleaks git \
    --redact=100 \
    --exit-code 42 \
    --log-opts="--all" \
    --report-format json \
    --report-path "$TMP/gitleaks.json" .

jq -e 'map({
  RuleID, Description, File,
  StartLine, EndLine, Commit, Fingerprint
})' "$TMP/gitleaks.json" \
    > "$OUT/gitleaks-report.json" || ((FAILURES+=1))

CHECKOV="$HOME/cybersecurity-governance-venv/bin/checkov"

if [ ! -x "$CHECKOV" ]; then
    CHECKOV=checkov
fi

run_scan checkov "0 1" "$CHECKOV" \
    -d week-5 \
    --framework terraform \
    --compact \
    --output json

jq -e '
if type == "array" then . else [.] end |
map({
  check_type,
  summary,
  results: {
    failed_checks: [
      .results.failed_checks[]? |
      {check_id,check_name,file_path,resource}
    ]
  }
})' "$TMP/checkov.stdout" \
    > "$OUT/checkov.json" || ((FAILURES+=1))

run_scan live-manifests "0" kubectl get deploy web db -o yaml

run_scan kube-score "0 1" bash -c \
    'kube-score score - < "$1"' _ "$TMP/live-manifests.stdout"

cp "$TMP/kube-score.stdout" "$OUT/kube-score.txt"

if [ "${INCLUDE_LYNIS:-0}" = "1" ] && command -v lynis >/dev/null 2>&1; then

    run_scan lynis "0" lynis audit system --quick --no-colors \
        --logfile "$TMP/lynis.log" \
        --report-file "$TMP/lynis.dat"

    if [ -s "$TMP/lynis.dat" ]; then
        {
            grep '^hardening_index=' "$TMP/lynis.dat"
            echo "Warnings: $(grep -c '^warning\[\]=' "$TMP/lynis.dat")"
            echo "Suggestions: $(grep -c '^suggestion\[\]=' "$TMP/lynis.dat")"
        } > "$OUT/lynis-summary.txt"
    else
        ((FAILURES+=1))
    fi
fi

ELAPSED=$((SECONDS - START))

{
    echo "Evidence directory: $OUT"
    echo "Runtime: $ELAPSED seconds"
    echo "Execution failures: $FAILURES"

    if [ "$ELAPSED" -lt 300 ] && [ "$FAILURES" -eq 0 ]; then
        echo "Collection result: PASS"
    else
        echo "Collection result: INCOMPLETE"
    fi
} | tee "$OUT/runtime.txt"

if [ "$FAILURES" -eq 0 ] && [ "$ELAPSED" -lt 300 ]; then
    rm -rf -- "$TMP"
    exit 0
else
    echo "Private diagnostic files: $TMP"
    exit 1
fi
