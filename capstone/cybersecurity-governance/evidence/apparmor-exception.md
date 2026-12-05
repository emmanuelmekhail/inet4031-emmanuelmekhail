# Temporary PostgreSQL AppArmor Exception

Date: December 5, 2026

## Issue

Ubuntu kernel 7.0.0-44 and the installed containerd runtime prevent PostgreSQL processes from signalling each other under the default AppArmor profile.

## Treatment

Temporarily configure only the PostgreSQL main container to run without AppArmor confinement.

## Compensating Controls

- PostgreSQL runs as non-root UID 999.
- Privilege escalation is prohibited.
- CPU and memory limits remain enforced.
- Database ingress remains restricted by the db-clients NetworkPolicy.
- AppArmor remains enabled on the host and other containers.

## Risk

The database loses AppArmor confinement during the exception period.

Owner: Sam Whitfield
Approval: Proposed temporary exception; stakeholder approval not yet recorded.

## Resolution

Remove the exception when a K3s release containing the corrected containerd AppArmor implementation becomes available. Retest database recovery and connectivity.

## Evidence

- apparmor-incident.txt
- apparmor-probe.txt

Reference:
https://github.com/containerd/containerd/issues/14485
