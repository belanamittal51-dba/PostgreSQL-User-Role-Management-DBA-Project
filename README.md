# PostgreSQL User, Role & Privilege Management — Junior DBA Security Lab

<p align="center">
  <img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white" alt="PostgreSQL 15+">
  <img src="https://img.shields.io/badge/Hands--on-RBAC-blue" alt="RBAC hands-on">
  <img src="https://img.shields.io/badge/Security-Least%20Privilege-green" alt="Least privilege">
  <img src="https://img.shields.io/badge/Lab-AWS%20EC2%20%7C%20Linux-orange" alt="AWS EC2 Linux lab">
  <img src="https://img.shields.io/badge/Portfolio-Junior%20DBA-purple" alt="Junior DBA portfolio">
</p>

A beginner-friendly, practical **PostgreSQL DBA portfolio project** for learning how to create users and group roles, design least-privilege access, grant/revoke permissions, test access, and review security in a fictional **Admission Management System**.

This repository is focused on database security and access management. It complements my [PostgreSQL Installation & Configuration project](https://github.com/belanamittal51-dba/PostgreSQL-Installation-Configuration-Verification-on-Linux-Server) and demonstrates a different DBA skill area.

> **Learning lab only:** Use a disposable database and test accounts. Review scripts before running. Never commit passwords, AWS credentials, private keys, production dumps, or personal data.

## Junior DBA — Start here

If you are new to PostgreSQL, follow this path in order:

1. Read [What is a PostgreSQL role?](docs/junior-dba-learning-path.md#what-is-a-postgresql-role)
2. Understand the [role design diagram](docs/role-architecture.svg) and [privilege matrix](docs/privilege-matrix.md).
3. Prepare a Linux VM / AWS EC2 lab with PostgreSQL 15+ and connect with `psql`.
4. Follow the [step-by-step execution guide](docs/execution-guide.md).
5. Review each SQL file, execute it in the lab, and verify the result using a non-admin login.
6. Capture your own genuine screenshots using the [evidence checklist](screenshots/evidence/README.md).
7. Practice the [junior DBA interview questions](docs/junior-dba-learning-path.md#interview-questions-with-short-answers).

## Project snapshot

| Skill | What this project demonstrates |
|---|---|
| Role architecture | LOGIN users vs NOLOGIN group / capability roles |
| Business access | DBA, developer, app service, manager, executive, analyst and audit identities |
| Permission layers | Database, schema, table/view, sequence and future-object privileges |
| Access lifecycle | GRANT, REVOKE, membership, verification and offboarding |
| Security | Least privilege, no unnecessary SUPERUSER, safe password handling |
| Validation | Catalog queries, psql listings, positive and negative access tests |
| Portfolio evidence | Reproducible SQL, documentation, privilege matrix and PNG screenshots |

## Role design visual

<p align="center">
  <img src="docs/role-architecture.svg" alt="PostgreSQL role-based access architecture" width="900">
</p>

**Concept:** Individual LOGIN identities receive reviewed access through reusable NOLOGIN group roles. Group roles receive object privileges; the login role is added to the appropriate group. Database, schema and object permissions must still be checked separately.

## Personas and access model

| Persona | LOGIN role | Group role(s) | Intended access |
|---|---|---|---|
| DBA operator | `dba_operator` | `dba_operations` | Reviewed operational DBA tasks |
| Application developer | `app_developer` | `admission_read` | Lab read/debug access |
| Application service | `app_service` | `application_role` | Application runtime only |
| Admission manager | `admission_mgr` | `admission_write`, `reporting_read` | Approved updates and reports |
| Admission executive | `admission_exec` | `admission_read` | Read-only admission data |
| Reporting analyst | `reporting_analyst` | `reporting_read` | Approved reporting objects |
| Audit team | `audit_user` | `audit_read` | Read-only audit review |

This is an educational starting design, not a production authorization policy. Real environments should use approved views, sensitive-data controls, auditing and business review.

## Repository structure

```text
.
├── README.md
├── commands/
│   ├── 01-role-architecture.sql
│   ├── 02-object-privileges.sql
│   ├── 03-verification-and-audit.sql
│   ├── 04-revoke-and-offboard.sql
│   └── task-specific SQL exercises
├── docs/
│   ├── junior-dba-learning-path.md
│   ├── execution-guide.md
│   ├── privilege-matrix.md
│   ├── project-overview.md
│   ├── role-design.md
│   └── role-architecture.svg
└── screenshots/
    └── evidence/
        └── README.md
```

## Lab environment

- PostgreSQL 15+ (examples target PostgreSQL 17)
- Linux VM or AWS EC2 (Amazon Linux 2023 / Ubuntu)
- SSH client such as MobaXterm
- `psql` client and administrative access for initial lab setup
- Disposable database: `admission_lab`

Keep SSH restricted to your trusted IP. Do not expose PostgreSQL port 5432 publicly. Prefer local access, private networking, VPN or a narrowly restricted source IP.

## Quick start

### 1. Connect as PostgreSQL administrator

On Linux:

```bash
sudo -iu postgres psql
```

Inside `psql`:

```sql
CREATE DATABASE admission_lab;
\\c admission_lab
```

If the database already exists, verify it and connect instead of creating it again.

### 2. Run the core scripts

From the repository root, execute these as a PostgreSQL administrator against the **disposable lab database**:

```bash
sudo -iu postgres psql -d admission_lab -f commands/01-role-architecture.sql
sudo -iu postgres psql -d admission_lab -f commands/02-object-privileges.sql
sudo -iu postgres psql -d admission_lab -f commands/03-verification-and-audit.sql
```

Review `commands/04-revoke-and-offboard.sql` separately; it deliberately changes access. Task-focused SQL files are smaller assignment exercises—read their comments and assumptions before running.

See the full [execution guide](docs/execution-guide.md) for setup, password configuration, verification and troubleshooting.

### 3. Set passwords safely

Use the interactive psql command for each selected LOGIN role, for example:

```text
\\password app_service
```

Do not put passwords in SQL scripts, shell history, screenshots or Git. Use an approved secrets manager in real environments.

## Evidence gallery — existing PNGs

This repository contains task screenshots. Click to view full-size images; capture any additional evidence from your own lab and label it clearly.

| Practical | Evidence |
|---|---|
| Role architecture | [Task 1.1 PNG](task%201.1.png) · [Task 1.2 PNG](task%201.2.png) · [Task 1.3 PNG](task%201.3.png) |
| Role and access | [Task 2.1 PNG](task%202.1.png) · [Task 3.1 PNG](task%203.1.png) |
| Permission validation | [Task 4.1 PNG](task%204.1%20commands.png) · [Task 5.1 PNG](task%205.1.png) |
| Later practicals | [Task 7 PNG](task%207.png) · [Task 10 PNG](task%2010.png) · [Task 12 PNG](task%2012%20.png) |

See [Evidence Screenshot Guide](screenshots/evidence/README.md) for suggested screenshots, filenames and safe publishing practices.

## Validation checklist

- [ ] Group roles are NOLOGIN; individual accounts use LOGIN.
- [ ] Every user has only intended group memberships.
- [ ] Database CONNECT, schema USAGE and table/view privileges are checked separately.
- [ ] Read-only users can perform approved SELECTs and cannot perform unapproved writes.
- [ ] Manager write access is limited to reviewed business actions.
- [ ] Application service identity has only runtime permissions.
- [ ] Sequence privileges are reviewed where inserts use serial/identity values.
- [ ] Default privileges are configured for future objects when needed.
- [ ] GRANT / REVOKE changes are verified with test accounts.
- [ ] No unnecessary SUPERUSER, CREATEDB, CREATEROLE, replication or BYPASSRLS attributes.
- [ ] Scripts and screenshots contain no secrets or production data.

## DBA security principles practiced

1. **Least privilege:** give each identity only the access it needs.
2. **Group-based grants:** grant permissions to NOLOGIN groups, then manage membership.
3. **Separation of duties:** human users, application service accounts and reporting users are distinct.
4. **Layered privileges:** database access does not automatically grant schema or table access.
5. **Controlled lifecycle:** onboarding, role changes, revocation and offboarding must be tested.
6. **Evidence-based validation:** verify using real non-admin accounts, not only a role diagram.
7. **Production caution:** avoid unnecessary SUPERUSER and broad role attributes.

## Learning outcomes

After completing the lab, a beginner should be able to:

- Explain LOGIN roles, NOLOGIN groups and role membership.
- Build a role model from business personas.
- Apply and inspect database, schema, table and sequence privileges.
- Use GRANT, REVOKE and membership to manage access.
- Validate allowed and denied actions with separate test logins.
- Discuss PostgreSQL RBAC and least privilege in a junior DBA interview.

## Official PostgreSQL references

- [PostgreSQL 17 — Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [PostgreSQL 17 — GRANT](https://www.postgresql.org/docs/17/sql-grant.html)
- [PostgreSQL 17 — REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [PostgreSQL 17 — Privileges](https://www.postgresql.org/docs/17/ddl-priv.html)
- [PostgreSQL 17 — Row Security Policies](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)

---
**Maintainer:** [belanamittal51-dba](https://github.com/belanamittal51-dba) · **Project:** PostgreSQL DBA security practice
