# Secrets Handling Policy

## Purpose

Prevent unauthorized disclosure of passwords, tokens and other credentials.

## Scope

Application configuration, Git repositories, Kubernetes Secrets and audit evidence.

## Requirements

- Credentials must not be hardcoded or committed to Git.
- Sensitive application configuration must use Kubernetes Secrets.
- Repository history must be scanned using Gitleaks.
- Confirmed exposed credentials must be removed from current use and rotated.
- False positives must be investigated and documented.
- Secret values must be redacted from audit evidence.

## Roles

Sam Whitfield manages technical secret protections.
Elena Brandt reviews findings and compliance documentation.

## Compliance Verification

Controls C-02, C-05, C-09 and C-11.

## Exceptions

Any exception must be documented in the risk register and reviewed by the responsible owner.

Review date: March 4, 2027.
