# PostgreSQL Admission Application — Role Architecture

## Business scenario

A fictional organization operates an admission management database. Access is separated by job responsibility. This lab models seven personas and uses reusable permission groups rather than scattering direct object grants across individual accounts.

## Design principles

- **NOLOGIN group roles** hold reusable permissions.
- **LOGIN roles** represent individual human or service identities.
- Grant only the access required for the person's job.
- Separate service credentials from human accounts.
- Do not grant SUPERUSER to normal users or application identities.
- Verify effective access by connecting as each test login.

## Proposed mapping

| Login role | Group membership | Why |
|---|---|---|
| `dba_user` | `dba_operations` | Trusted DBA administration; still avoid SUPERUSER unless exceptional |
| `developer_user` | `admission_read` | Read test/application data; elevated changes require approved process |
| `app_service` | `application_role` | Runtime identity for application operations |
| `admission_manager` | `admission_write`, `reporting_read` | Manage permitted admission records and read reports |
| `admission_exec` | `admission_read` | Read-only operational access |
| `report_analyst` | `reporting_read` | Access approved reporting datasets |
| `audit_user` | `admission_read` | Read-only evidence; in a real system use dedicated audit views and log controls |

## Group role responsibilities

| Group role | Permission intent | LOGIN |
|---|---|---|
| `admission_read` | SELECT approved admission data | NO |
| `admission_write` | SELECT and carefully scoped INSERT/UPDATE | NO |
| `reporting_read` | SELECT approved reports/views | NO |
| `application_role` | Application-required schema/object access only | NO |
| `dba_operations` | Approved database operational duties | NO |

## Important implementation notes

1. Role membership does not magically grant every object privilege. Database CONNECT, schema USAGE, table/view rights, and sequence rights are separate.
2. A DBA operations group is not automatically a SUPERUSER group. Define operational permissions carefully.
3. For sensitive columns, use views or column privileges. For row-specific access, evaluate Row-Level Security (RLS).
4. Default privileges apply to objects created by a particular owner; they are not a global permission switch.
5. Test with separate logins and confirm both allowed and denied actions.

This architecture is an educational starting point. Production RBAC must be reviewed against actual business processes, data classification, audit requirements and PostgreSQL version.
