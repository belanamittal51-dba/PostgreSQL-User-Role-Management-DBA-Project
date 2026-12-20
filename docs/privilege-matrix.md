# PostgreSQL Admission Lab — Privilege Matrix

This is a proposed learning-lab access model. Confirm business needs before using it in a real environment.

| Persona | LOGIN account | Group role(s) | Intended access | Avoid |
|---|---|---|---|---|
| Database Administrator | `dba_user` | `dba_operations` | DBA-approved administration and maintenance | Routine SUPERUSER |
| Application Developer | `developer_user` | `admission_read` | Read data and support debugging | Direct production data changes by default |
| Application Service User | `app_service` | `application_role` | Runtime operations required by app | Interactive human use, broad ownership |
| Admission Manager | `admission_manager` | `admission_write`, `reporting_read` | Approved admission updates and reports | DDL or role administration |
| Admission Executive | `admission_exec` | `admission_read` | Read admission records | INSERT, UPDATE, DELETE |
| Reporting Analyst | `report_analyst` | `reporting_read` | Approved views / reporting tables | Raw sensitive data and write access |
| Audit Team | `audit_user` | `admission_read` | Read-only review access in this simplified lab | Changing business records or audit evidence |

## Privilege layers to check

| Layer | What to verify |
|---|---|
| Role attributes | LOGIN, NOLOGIN, SUPERUSER, CREATEDB, CREATEROLE, replication |
| Database | CONNECT, CREATE, TEMPORARY |
| Schema | USAGE, CREATE |
| Tables / views | SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER |
| Sequences | USAGE, SELECT, UPDATE |
| Membership | Who is a member of which group; inheritance / SET behavior |
| Future objects | Default privileges for the object owner |

**Principle:** a successful login does not prove object access, and a database-level grant does not imply table-level permission. Validate with real test accounts.
