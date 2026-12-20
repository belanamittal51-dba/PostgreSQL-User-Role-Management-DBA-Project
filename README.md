# PostgreSQL User, Role & Privilege Management — Junior DBA Portfolio Lab

<p align="center">
<img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white"><img src="https://img.shields.io/badge/RBAC-Least%20Privilege-green"><img src="https://img.shields.io/badge/Lab-AWS%20EC2%20%7C%20Linux-orange"><img src="https://img.shields.io/badge/Portfolio-Junior%20DBA-blue">
</p>

A practical, easy-to-follow **PostgreSQL DBA security project** for a fictional Admission Management System. Practice login users, group roles, role membership, GRANT/REVOKE, table privileges, access testing, and security checks. Built as a junior-level portfolio lab and a companion to my [PostgreSQL Installation & Configuration project](https://github.com/belanamittal51-dba/PostgreSQL-Installation-Configuration-Verification-on-Linux-Server)—same clear structure, different topic and tasks.

> **Safety first:** Use a disposable lab database only. Never upload passwords, AWS credentials, private keys, real applicant information, or production backups. Screenshots must be genuine results from your own lab.

## Start here — easiest learning path

1. **[Project overview — What / Why / How](docs/project-overview.md)**
2. **[Role design and access matrix](docs/role-design.md)**
3. **[Junior DBA learning path](docs/junior-dba-learning-path.md)**
4. **[Step-by-step execution guide](docs/execution-guide.md)**
5. **[Quick SQL reference](docs/quick-reference.md)**
6. Run scripts in the `commands/` folder in order.
7. **[Verify access and capture proof](docs/privilege-matrix.md)** and see the existing [PNG task screenshots](screenshots/evidence/README.md).
8. [Junior DBA interview questions](docs/junior-dba-interview-questions.md) and explain what you actually tested.

## What you learn / Why it matters / Proof

| Skill | Why a DBA uses it | How to prove it |
|---|---|---|
| LOGIN vs NOLOGIN | Separate account identity from permission groups | `\\du` |
| Role membership | Manage permissions centrally | Query `pg_auth_members` |
| Least privilege | Prevent unnecessary access and risky changes | Read/write tests using different users |
| Database CONNECT | Control who can connect | `has_database_privilege()` |
| Schema USAGE | Control access to object namespace | `has_schema_privilege()` |
| Table SELECT / INSERT / UPDATE | Give only approved data operations | `\\dp`, `has_table_privilege()` |
| GRANT / REVOKE | Onboard, change access, offboard | Run and verify grant/revoke |
| Security review | Find powerful roles and permissions | `pg_roles` and ACL queries |

## Admission application role map

```mermaid
flowchart TD
  DB[(admission_lab)]
  DBA[dba_operator LOGIN] --> DG[dba_operations NOLOGIN]
  DEV[app_developer LOGIN] --> R[admission_read NOLOGIN]
  EX[admission_executive LOGIN] --> R
  M[admission_manager LOGIN] --> R
  M --> W[admission_write NOLOGIN]
  M --> REP[reporting_read NOLOGIN]
  A[reporting_analyst LOGIN] --> REP
  S[app_service LOGIN] --> APP[application_role NOLOGIN]
  AUD[audit_user LOGIN] --> AR[audit_read NOLOGIN]
  DG --> DB
  R --> DB
  W --> DB
  REP --> DB
  APP --> DB
  AR --> DB
```

Group roles are NOLOGIN; individual accounts are LOGIN. This training model intentionally avoids making every user SUPERUSER. Production security needs formal approval, sensitive-data views, RLS where appropriate, audit controls, and regular access reviews.

## Quick setup (Linux / AWS EC2 / MobaXterm)

Requirements: PostgreSQL 15+, `psql`, a lab administrator, and a disposable database. Install steps are in the linked installation project.

Create the lab database once:
```bash
sudo -iu postgres psql
```
Inside psql:
```sql
CREATE DATABASE admission_lab;
\q
```
If it already exists, skip database creation.

From the repository root, run as an administrator against the **lab only**:
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/01-role-architecture.sql
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/02-object-privileges.sql
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/03-verification-and-audit.sql
```
Read the scripts first; the revoke/offboarding script changes access and should be run separately.

### Passwords — safe method
Do not store literal passwords in command files or README. Set them interactively:
```text
sudo -iu postgres psql
\password app_service
\password app_developer
\password admission_mgr
\password admission_exec
\password reporting_analyst
\password audit_user
\password dba_operator
\q
```
Use unique strong passwords. Never commit secrets or paste them into screenshots.

## Verify like a DBA

Inside psql:
```sql
\du
\l
\dn+
\dp
```
Then connect as separate normal users:
- Read-only account: SELECT succeeds; INSERT/UPDATE should be denied.
- Manager: approved changes work; unrelated access stays restricted.
- App service: only required application rights work.
- Reporting analyst: SELECT only.
- Revoke group membership and verify the access changes.

**An admin's successful query is not proof of a normal user's access. Test using the actual login.**

## Repository guide

| Folder / file | Purpose |
|---|---|
| `commands/` | Ordered SQL tasks, role creation, grants, verification and offboarding |
| `docs/project-overview.md` | What / why / how / practical proof |
| `docs/role-design.md` | Job roles and access model |
| `docs/privilege-matrix.md` | Permissions by user/group |
| `docs/junior-dba-learning-path.md` | Beginner-to-intermediate revision |
| `docs/execution-guide.md` | Practical steps and expected outcomes |
| `docs/quick-reference.md` | Handy PostgreSQL role commands |
| `docs/role-architecture.svg` | Visual role diagram |
| `screenshots/evidence/` | Existing task PNGs and screenshot guidance |

## Existing PNG proof

Your existing task PNG screenshots are preserved. Open the [Evidence Guide](screenshots/evidence/README.md) for the task screenshot index and how to add new screenshots. New screenshots should be captured from your own live lab run, not fabricated.

## Job / portfolio checklist

- [ ] Explain LOGIN user vs NOLOGIN group role
- [ ] Draw role membership and describe least privilege
- [ ] Show CONNECT, schema USAGE, table and sequence permissions separately
- [ ] Prove SELECT works and restricted INSERT fails as read-only user
- [ ] Demonstrate GRANT and REVOKE
- [ ] Review role attributes; explain why business users are not SUPERUSER
- [ ] Upload genuine screenshots and a short project summary
- [ ] Explain your own lab setup, errors, troubleshooting and results honestly

## Official PostgreSQL references
- [PostgreSQL 17 — Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [GRANT](https://www.postgresql.org/docs/17/sql-grant.html) · [REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [Privileges](https://www.postgresql.org/docs/17/ddl-priv.html) · [Row Security](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)

**Maintainer:** [belanamittal51-dba](https://github.com/belanamittal51-dba) · Junior PostgreSQL DBA Security Lab
