# Admission Management PostgreSQL Role Design

## Simple rule
- **LOGIN role = a user/application account that connects** and has its own credential.
- **NOLOGIN role = a permission group**; no password, holds grants, and logins inherit its access.
- Grant permissions to groups, then add individual logins to groups. This is easier to manage and audit.

## Role map
| Login | Group role(s) | Intended access |
|---|---|---|
| dba_operator | dba_operations | DBA lab operator; admin elevation must be controlled separately |
| app_developer | admission_read | Read/test data; no business writes |
| app_service | application_role | Application SELECT/INSERT/UPDATE needed for this demo |
| admission_manager | admission_read, admission_write, reporting_read | Read and approved updates |
| admission_executive | admission_read | Read-only |
| reporting_analyst | reporting_read | Read/report only |
| audit_user | audit_read | Read-only review |

## Permission matrix
| Group | CONNECT | Schema USAGE | SELECT | INSERT | UPDATE | DELETE |
|---|---:|---:|---:|---:|---:|---:|
| admission_read | Yes | Yes | Yes | No | No | No |
| admission_write | Yes | Yes | Not automatic | Named tables | Named tables | No |
| reporting_read | Yes | Yes | Yes | No | No | No |
| application_role | Yes | Yes | Yes | Yes | Yes | No |
| audit_read | Yes | Yes | Yes | No | No | No |

## Least privilege
Do not give SUPERUSER, CREATEDB, CREATEROLE, replication, or bypass-RLS powers to routine business/application users. This lab is a learning example, not a complete production admission system. Production needs data masking, row-level security where appropriate, audit policy, backup/recovery, and approved access reviews.
