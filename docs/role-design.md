# Admission System Role Design

## Principles
- Individual accounts use LOGIN; permission groups use NOLOGIN.
- Assign permissions to group roles and grant group membership to users.
- Give only the access required for the job (least privilege).
- Application service accounts are not human accounts and must not be SUPERUSER.
- Use a separate owner role for objects; do not use the app login as table owner.

## Example group roles
| Group role | Purpose | Typical access |
|---|---|---|
| admission_read | Read admission information | SELECT |
| admission_write | Admission operations | SELECT, INSERT, UPDATE; DELETE only if justified |
| reporting_read | Reports | SELECT on approved tables/views |
| application_role | Application backend | Minimum CRUD needed by the application |
| dba_operations | Operational DBA duties | Controlled administration; not a substitute for superuser |

## Example login roles
| Login role | Job | Group membership |
|---|---|---|
| dba_lab_user | DBA practice account | dba_operations |
| developer_lab | Developer | admission_read, application_role (lab-specific) |
| admission_app | Service account | application_role |
| admission_manager | Manager | admission_read, admission_write |
| admission_exec | Executive | admission_read, limited admission_write |
| reporting_analyst | Analyst | reporting_read |
| audit_reader | Audit | approved read/audit access |

Review this model with the privilege matrix before granting. A DBA login should receive only the admin abilities actually needed; avoid granting SUPERUSER casually.
