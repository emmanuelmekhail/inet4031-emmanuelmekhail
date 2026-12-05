# Access Control Policy

## Purpose

Limit access to the Statustracker platform to authorized users and workloads.

## Scope

All Kubernetes workloads, ServiceAccounts and administrative accounts.

## Requirements

- Applications must use dedicated ServiceAccounts.
- Permissions must follow the principle of least privilege.
- ServiceAccounts must not access secrets unless required.
- Database connections must be limited to authorized workloads.
- Administrative changes must go through approved pull requests.

## Roles

Sam Whitfield maintains access controls.
Elena Brandt reviews compliance evidence.

## Compliance Verification

Controls C-05 through C-11 verify access restrictions, network policies and repository protection.

## Exceptions

Exceptions must be documented in the risk register and reviewed by the appropriate owner.

Review date: March 4, 2027.
