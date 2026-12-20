# Admission Management — Role & Permission Matrix

Training example only. Real systems require approved business requirements and a security review.

| User / team | Group role | Typical access | LOGIN? | SUPERUSER? |
|---|---|---|---|---|
| DBA operator | dba_operations | Approved maintenance/admin duties | Yes | Avoid by default; elevated privileges only if required |
| Application developer | admission_read, admission_write | Read/change app data; no role admin | Yes | No |
| Application service | application_role | Runtime permissions only | Yes | No |
| Admission manager | admission_read | Read approved admission records/reports | Yes | No |
| Admission executive | admission_read | Approved limited read access | Yes | No |
| Reporting analyst | reporting_read | Read-only reporting | Yes | No |
| Audit team | admission_read or dedicated audit role | Approved read-only views/data | Yes | No |
| admission_read | — | SELECT on approved tables | No | No |
| admission_write | — | INSERT/UPDATE/DELETE on approved tables | No | No |
| reporting_read | — | SELECT only | No | No |
| application_role | — | App-specific table/sequence access | No | No |
| dba_operations | — | Reviewed DBA permission bundle | No | No |

## Key concepts
- PostgreSQL uses roles for both users and permission groups.
- LOGIN means a role can authenticate; NOLOGIN is commonly used for groups.
- GRANT group_role TO login_role adds group membership.
- CONNECT, schema USAGE, table privileges and sequence privileges are different.
- Do not automatically expose every table to audit users; consider approved views and sensitive-column restrictions.
- A DBA login is not automatically a SUPERUSER. Prefer documented, scoped administration.
