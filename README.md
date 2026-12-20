# PostgreSQL User, Role & Privilege Management — DBA Security Lab

<p align="center">
  <img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white" alt="PostgreSQL 15+">
  <img src="https://img.shields.io/badge/Focus-RBAC%20%7C%20Least%20Privilege-blue" alt="RBAC and least privilege">
  <img src="https://img.shields.io/badge/Lab-AWS%20EC2%20%7C%20Linux-orange" alt="AWS EC2 Linux lab">
  <img src="https://img.shields.io/badge/Portfolio-Hands--on%20DBA-green" alt="Hands on DBA portfolio">
</p>

A hands-on PostgreSQL DBA portfolio project for designing role-based access control (RBAC), creating secure login and group roles, granting object-level permissions, testing access boundaries, and auditing privileges for a fictional **Admission Management System**.

**This project focuses on database security and access governance**—it complements my PostgreSQL installation and configuration project rather than duplicating it.

> **Safety:** Learning lab only. Use a disposable database and non-production accounts. Review scripts before running. Never commit passwords, cloud credentials, production dumps, or personal data.

## Project snapshot

| Area | Practical work |
|---|---|
| Role strategy | LOGIN users vs NOLOGIN group roles; membership and inheritance |
| Business access | DBA, developer, application service, manager, executive, analyst and audit users |
| Permission scope | Database, schema, tables, sequences, views and future objects |
| Security controls | Least privilege, GRANT/REVOKE, secure authentication guidance, offboarding |
| Validation | Catalog queries, psql role/privilege listings, positive and negative login tests |
| Portfolio evidence | SQL scripts, role matrix, execution notes and PNG screenshots |

## RBAC design at a glance

```mermaid
flowchart TB
    subgraph PEOPLE[Individual LOGIN roles]
      DBA[dba_user]
      DEV[developer_user]
      APP[app_service]
      MGR[admission_manager]
      EXE[admission_exec]
      ANA[report_analyst]
      AUD[audit_user]
    end
    subgraph GROUPS[NOLOGIN permission groups]
      OPS[dba_operations]
      READ[admission_read]
      WRITE[admission_write]
      REPORT[reporting_read]
      SERVICE[application_role]
    end
    DBA --> OPS
    DEV --> READ
    APP --> SERVICE
    MGR --> WRITE
    MGR --> REPORT
    EXE --> READ
    ANA --> REPORT
    AUD --> READ
    subgraph OBJECTS[Admission lab objects]
      DB[(admission_lab)]
      SCH[admission schema]
      TBL[student / application / department]
      VW[approved reporting views]
    end
    OPS --> DB
    READ --> TBL
    WRITE --> TBL
    REPORT --> VW
    SERVICE --> SCH
```

See [role design](docs/role-design.md) and [privilege matrix](docs/privilege-matrix.md). Membership is a starting design, not a universal production policy; validate each user's business need.

## Repository contents

- **commands/** — ordered SQL exercises for role creation, object grants, verification, revocation and assignment-focused practice.
- **docs/project-overview.md** — scenario, objectives and scope.
- **docs/role-design.md** — account-to-group architecture and DBA security reasoning.
- **docs/privilege-matrix.md** — access matrix for each business persona.
- **docs/execution-guide.md** — run and validate the practical step by step.
- **screenshots/evidence/** — store real terminal/psql screenshots and evidence notes.

## Lab environment

- PostgreSQL 15+ (examples target PostgreSQL 17)
- Linux VM or AWS EC2 (Amazon Linux 2023 / Ubuntu)
- SSH client such as MobaXterm
- psql client and administrative access for initial setup
- Disposable lab database named **admission_lab**

Keep SSH limited to your trusted IP. Do not expose PostgreSQL port 5432 to the public internet. Prefer local access, private networking, VPN, or a tightly restricted source IP.

## Quick start

### 1. Connect as PostgreSQL administrator

On Linux:

```bash
sudo -iu postgres psql
```

In psql, create and connect to the disposable lab database:

```sql
CREATE DATABASE admission_lab;
\\c admission_lab
```

### 2. Run the practical scripts in order

From the repository directory, run each file as a PostgreSQL administrator:

```bash
sudo -iu postgres psql -d admission_lab -f commands/01-role-architecture.sql
sudo -iu postgres psql -d admission_lab -f commands/02-object-privileges.sql
sudo -iu postgres psql -d admission_lab -f commands/03-verification-and-audit.sql
```

Review **commands/04-revoke-and-offboard.sql** separately; it deliberately changes access. The task-specific SQL files provide smaller assignment exercises. See [execution guide](docs/execution-guide.md) for order and verification.

### 3. Set test passwords securely

Scripts intentionally contain no passwords. Set one interactively in psql using the password command for the selected test role. Use an approved secrets manager for real environments.

## Evidence gallery

Task-specific PNG evidence is already present in this repository. Open selected examples below; capture new screenshots only after running the practical in your own lab.

| Practical evidence | PNG |
|---|---|
| Role and access exercise | [Task 1.1](task%201.1.png) · [Task 1.2](task%201.2.png) · [Task 1.3](task%201.3.png) |
| Role / privilege exercise | [Task 2.1](task%202.1.png) · [Task 3.1](task%203.1.png) |
| Permission verification | [Task 4.1 commands](task%204.1%20commands.png) · [Task 5.1](task%205.1.png) |
| Later task evidence | [Task 7](task%207.png) · [Task 10](task%2010.png) · [Task 12](task%2012%20.png) |

**Evidence integrity:** Screenshots support the practical but do not replace reproducible SQL. Review images for credentials, personal data and unnecessary infrastructure details before publishing.

## Validation checklist

- [ ] Group roles are NOLOGIN; individual accounts use LOGIN.
- [ ] Users have only intended group memberships.
- [ ] Database CONNECT, schema USAGE and table/view privileges are checked separately.
- [ ] Reporting and executive logins can read approved data but cannot perform unauthorized writes.
- [ ] Manager write operations work only where explicitly granted.
- [ ] Application identity has only privileges needed by the application.
- [ ] Restricted actions fail with an expected permission-denied error.
- [ ] GRANT / REVOKE changes are verified after execution.
- [ ] Role memberships and effective grants are checked with catalog queries.
- [ ] Screenshots and scripts contain no secrets or production data.

## Security principles demonstrated

1. **Least privilege:** give each account minimum required access.
2. **Group-based grants:** assign object permissions to NOLOGIN roles; add users through membership.
3. **Separation of duties:** human operators, application services and reporting identities are distinct.
4. **Layered privileges:** database access does not automatically grant schema, table or sequence access.
5. **Controlled lifecycle:** onboarding, role changes, revocation and offboarding must be tested.
6. **Evidence-based review:** verify actual access using test logins—not only the intended role diagram.
7. **Production caution:** avoid unnecessary SUPERUSER, CREATEDB, CREATEROLE, replication or BYPASSRLS attributes.

## Learning outcomes

- Build a PostgreSQL access model from business personas.
- Distinguish LOGIN roles from reusable NOLOGIN groups.
- Apply and inspect database, schema and object privileges.
- Use GRANT, REVOKE and membership for access lifecycle management.
- Validate both permitted and denied actions.
- Explain PostgreSQL RBAC and least privilege in a DBA interview.

## Official references

- [PostgreSQL 17 — Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [PostgreSQL 17 — GRANT](https://www.postgresql.org/docs/17/sql-grant.html)
- [PostgreSQL 17 — REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [PostgreSQL 17 — Privileges](https://www.postgresql.org/docs/17/ddl-priv.html)
- [PostgreSQL 17 — Row Security Policies](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)

---
**Maintainer:** [belanamittal51-dba](https://github.com/belanamittal51-dba) · **Project:** PostgreSQL DBA security practice
