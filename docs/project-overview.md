# Junior DBA Project Overview — User, Role & Privilege Management

## Scenario
A fictional organization uses PostgreSQL for an Admission Management System. DBA staff, developers, the application, managers, executives, reporting analysts, and auditors need different access.

## Goal
Learn to manage access with PostgreSQL roles and privileges instead of granting broad rights to every user.

## What / Why / How / Verify
- **What:** LOGIN roles identify users/services; NOLOGIN roles are reusable permission groups.
- **Why:** Group-based access simplifies least privilege, reviews, and offboarding.
- **How:** Create groups and users, grant group membership, grant database/schema/table/sequence rights, then use GRANT and REVOKE.
- **Verify:** Use \\du, catalog queries, has_*_privilege functions, and separate test logins to prove allowed and denied actions.

## Skills demonstrated
Role architecture, least privilege, database/schema/table permissions, sequence grants, role membership, effective-access checks, safe offboarding, and evidence documentation.

## Lab assumptions
PostgreSQL 15+; Linux or AWS EC2; SSH/MobaXterm; psql; disposable database admission_lab; admin account only for setup. Never practice destructive or security-changing commands against production.

## Deliverables
SQL scripts, access matrix, role diagram, beginner execution guide, verification queries, troubleshooting reference, and genuine screenshot evidence.

## Portfolio honesty
Explain which scripts you reviewed, which commands you personally ran, and which results you verified. A diagram or checked-in script alone is not proof of live execution.
