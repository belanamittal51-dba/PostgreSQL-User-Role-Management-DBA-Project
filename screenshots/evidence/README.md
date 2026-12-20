# Evidence Screenshot Guide

This project includes existing task PNGs in the repository root. This folder is for additional evidence captured from your own PostgreSQL lab runs.

## Suggested professional screenshot set

1. Linux OS and PostgreSQL version/service status
2. Database `admission_lab` and demo schema/table creation
3. `\\du` showing LOGIN accounts and NOLOGIN permission groups
4. Role membership and privilege matrix output
5. Successful SELECT as a read-only analyst/executive
6. Expected permission-denied write attempt as a read-only user
7. Approved manager operation and verification
8. GRANT/REVOKE or offboarding test, followed by updated permissions

## Screenshot naming

Use clear names, for example:

- `01-environment-version.png`
- `02-role-groups-and-logins.png`
- `03-privilege-matrix.png`
- `04-reporting-select-success.png`
- `05-readonly-write-denied.png`
- `06-manager-approved-update.png`
- `07-revoke-membership-verified.png`

## Evidence integrity and safety

Capture genuine output from your own lab. Do not generate fake terminal results or imply that an unrun script was tested. Hide passwords, tokens, private keys, personal information and production data before publishing. PNGs are useful proof, but keep the SQL and instructions so another learner can reproduce the task.
