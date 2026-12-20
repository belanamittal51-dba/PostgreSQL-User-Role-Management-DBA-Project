# PostgreSQL User, Role & Privilege Management — Junior DBA Security Lab

<p align="center">
  <img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white" alt="PostgreSQL 15+">
  <img src="https://img.shields.io/badge/Hands--on-RBAC-blue" alt="RBAC hands-on">
  <img src="https://img.shields.io/badge/Security-Least%20Privilege-green" alt="Least privilege">
  <img src="https://img.shields.io/badge/Lab-AWS%20EC2%20%7C%20Linux-orange" alt="AWS Linux lab">
  <img src="https://img.shields.io/badge/Portfolio-Junior%20DBA-purple" alt="Junior DBA portfolio">
</p>

A beginner-friendly, practical **PostgreSQL DBA portfolio project** for learning user creation, group-role design, database/schema/table privileges, GRANT/REVOKE, access testing, and security checks. The scenario is a fictional **Admission Management System**.

This project focuses on database access security and complements my [PostgreSQL Installation & Configuration project](https://github.com/belanamittal51-dba/PostgreSQL-Installation-Configuration-Verification-on-Linux-Server).

> **Lab safety:** Use a disposable database. Review SQL before running. Never commit passwords, AWS keys, private keys, real applicant data, or production backups. Screenshots must be genuine results from your own lab.

## Start here — beginner / junior DBA

1. [Project overview — What / Why / How](docs/project-overview.md)
2. [Junior DBA learning path + interview Q&A](docs/junior-dba-learning-path.md)
3. [Role design](docs/role-design.md) · [Privilege matrix](docs/privilege-matrix.md)
4. [Role architecture diagram](docs/role-architecture.svg)
5. [Step-by-step execution guide](docs/execution-guide.md)
6. [Quick SQL reference](docs/quick-reference.md)
7. Run the SQL scripts in order, then verify with separate non-admin logins.
8. Capture your own proof using the [PNG evidence checklist](screenshots/evidence/README.md).

## What / Why / How / Verify

| What you practice | Why a DBA uses it | How to prove it |
|---|---|---|
| LOGIN vs NOLOGIN roles | Separate user identity from permission group | `\\du`, catalog query |
| Group-based RBAC | Centralized grants and easier offboarding | Membership query |
| Least privilege | Reduce unauthorized or accidental changes | Test read-only and write accounts |
| Database/schema/table grants | Access is controlled at multiple layers | `has_*_privilege` functions |
| GRANT and REVOKE | Add/remove access safely | Verify after every change |
| Sequence/default privileges | Support inserts and future objects | Review sequence grants and default ACLs |
| Security review | Identify overpowered roles and unexpected access | Role attribute / ACL reports |

## Role design — admission application

| Job / identity | LOGIN role | NOLOGIN group | Lab access intention |
|---|---|---|---|
| DBA operator | `dba_operator` | `dba_operations` | Reviewed operational tasks; not automatically SUPERUSER |
| Developer | `app_developer` | `admission_read` | Read/debug access in lab |
| Application service | `app_service` | `application_role` | Runtime permissions only |
| Admission manager | `admission_mgr` | `admission_read`, `admission_write`, `reporting_read` | Approved reads, limited updates and reports |
| Admission executive | `admission_exec` | `admission_read` | Read-only records |
| Reporting analyst | `reporting_analyst` | `reporting_read` | Approved report objects |
| Audit team | `audit_user` | `audit_read` | Restricted read-only review |

This is an educational model, not a production policy. Use approved views, column permissions, RLS, audit controls, and business review for sensitive systems.

## Repository structure

```text
.
├── README.md
├── commands/
│   ├── 01-role-architecture.sql
│   ├── 02-object-privileges.sql
│   ├── 03-verification-and-audit.sql
│   ├── 04-revoke-and-offboard.sql
│   └── task-specific assignment SQL files
├── docs/
│   ├── project-overview.md
│   ├── junior-dba-learning-path.md
│   ├── execution-guide.md
│   ├── quick-reference.md
│   ├── role-design.md
│   ├── privilege-matrix.md
│   └── role-architecture.svg
└── screenshots/evidence/
    ├── role-access-design.png
    └── README.md
```

## Lab prerequisites

- PostgreSQL 15+ (examples target PostgreSQL 17)
- Linux VM or AWS EC2 (Amazon Linux 2023 / Ubuntu)
- SSH terminal or MobaXterm
- `psql` client and admin access for initial setup
- Disposable database: `admission_lab`

Keep SSH restricted to your trusted IP. Do not expose PostgreSQL 5432 publicly; prefer private networking, VPN, or a narrowly restricted source IP.

## Quick start

### 1. Create the lab database

```bash
sudo -iu postgres psql
```

Inside psql:

```sql
CREATE DATABASE admission_lab;
\\c admission_lab
```

If it already exists, connect to it instead of creating it again.

### 2. Run scripts in order

From the repository root, run as a PostgreSQL administrator against the **lab only**:

```bash
sudo -iu postgres psql -d admission_lab -f commands/01-role-architecture.sql
sudo -iu postgres psql -d admission_lab -f commands/02-object-privileges.sql
sudo -iu postgres psql -d admission_lab -f commands/03-verification-and-audit.sql
```

Run `commands/04-revoke-and-offboard.sql` separately because it changes access and disables a login. Read each script before executing. Use `commands/05-access-test-and-proof.sql` for privilege checks.

### 3. Set passwords safely

In psql, use interactive prompts:

```text
\\password app_service
\\password app_developer
\\password admission_mgr
\\password admission_exec
\\password reporting_analyst
\\password audit_user
\\password dba_operator
```

Never save literal passwords in Git, SQL scripts, shell history, or screenshots. Use an approved secrets manager in real environments.

### 4. Verify like a DBA

```text
\\du
\\l
\\dn+
\\dp
```

Then test using separate non-admin sessions:
- Read-only user: approved SELECT succeeds; unapproved INSERT/UPDATE should fail.
- Manager: approved write works; unrelated privileges remain unavailable.
- App service: only required runtime operations work.
- Revoke membership and verify the access is removed.

An administrator session is not proof of normal-user permissions.

## Existing task PNG evidence

Task screenshots already in the repository root are linked here. These are different from the role-design diagram; add further screenshots only from your own live lab runs.

| Practical | PNG |
|---|---|
| Role design / creation | [Task 1.1](task%201.1.png) · [Task 1.2](task%201.2.png) · [Task 1.3](task%201.3.png) |
| User and privilege tasks | [Task 2.1](task%202.1.png) · [Task 3.1](task%203.1.png) |
| Permission checks | [Task 4.1 commands](task%204.1%20commands.png) · [Task 5.1](task%205.1.png) |
| Later exercises | [Task 7](task%207.png) · [Task 10](task%2010.png) · [Task 12](task%2012%20.png) |
| Role architecture | [SVG diagram](docs/role-architecture.svg) |

See [Evidence Screenshot Guide](screenshots/evidence/README.md) for naming, proof points, and safe publishing.

## Portfolio / interview checklist

- [ ] Explain LOGIN user vs NOLOGIN group role in simple words.
- [ ] Draw the job personas and group membership.
- [ ] Show database CONNECT, schema USAGE, table and sequence rights separately.
- [ ] Demonstrate permitted SELECT and expected permission-denied write.
- [ ] Explain GRANT, REVOKE, role membership, and offboarding.
- [ ] Review role attributes and identify unnecessary powerful accounts.
- [ ] Capture genuine screenshots with readable commands and output.
- [ ] Keep passwords, cloud credentials, personal data, and production details out of Git.
- [ ] Describe exactly what you personally ran and verified in interviews.

## Official PostgreSQL references

- [PostgreSQL 17 — Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [PostgreSQL 17 — GRANT](https://www.postgresql.org/docs/17/sql-grant.html)
- [PostgreSQL 17 — REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [PostgreSQL 17 — Privileges](https://www.postgresql.org/docs/17/ddl-priv.html)
- [PostgreSQL 17 — Row Security Policies](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)

---
**Maintainer:** [belanamittal51-dba](https://github.com/belanamittal51-dba) · **Portfolio:** Junior PostgreSQL DBA Security Lab
