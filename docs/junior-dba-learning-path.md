# Junior PostgreSQL DBA Learning Path — Role & Access Security

A simple practical guide to understand this project, run it safely, and explain it in an interview.

## What is a PostgreSQL role?

PostgreSQL uses **roles** to represent people, applications, groups and permission sets. A role can log in only when it has the `LOGIN` attribute.

- **LOGIN role:** a user identity that can connect to PostgreSQL.
- **NOLOGIN role:** a reusable permission group. It cannot connect directly.
- **Membership:** grants a login identity the permissions of a group role (subject to role membership options and PostgreSQL version).
- **Privilege:** permission to perform an action, such as `CONNECT`, `USAGE`, `SELECT`, `INSERT`, or `UPDATE`.

## Simple role design

![PostgreSQL role design diagram](role-architecture.svg)

Use group roles to keep permissions manageable. Add or remove a person from a group instead of repeatedly granting table privileges to every individual.

## The seven personas in this lab

| Person / service | Login role | Group role | Typical access |
|---|---|---|---|
| DBA operator | `dba_operator` | `dba_operations` | Reviewed operational tasks |
| Developer | `app_developer` | `admission_read` | Read/debug access in lab |
| Application service | `app_service` | `application_role` | App runtime permissions only |
| Admission manager | `admission_mgr` | `admission_write`, `reporting_read` | Approved business updates + reports |
| Admission executive | `admission_exec` | `admission_read` | Read-only admission data |
| Reporting analyst | `reporting_analyst` | `reporting_read` | Approved reporting objects |
| Audit user | `audit_user` | `audit_read` | Read-only audit review |

This is a demonstration design, not a universal production policy. Audit access should normally be limited to approved views or audited data, not automatically all business tables.

## Beginner practical: run and understand

1. Install PostgreSQL 15+ in a disposable Linux VM or AWS EC2 lab.
2. Connect as the PostgreSQL admin: `sudo -iu postgres psql`.
3. Create and connect to a lab database: `CREATE DATABASE admission_lab;` then `\\c admission_lab`.
4. Review `commands/01-role-architecture.sql` before executing it.
5. Run the ordered scripts described in [execution guide](execution-guide.md).
6. Set passwords interactively using `\\password role_name`; never save passwords in Git.
7. Inspect roles with `\\du`, databases with `\\l`, schemas with `\\dn+`, and table grants with `\\dp`.
8. Connect using a non-admin test account and check both allowed and denied actions.
9. Capture your own real terminal screenshots and save them under `screenshots/evidence/`.

## Common permission layers

- Database: user may need `CONNECT`.
- Schema: user may need `USAGE` to resolve objects.
- Table/view: user needs specific actions such as `SELECT` or `UPDATE`.
- Sequence: inserts may need sequence permissions when a serial/identity sequence is used.
- Future objects: default privileges are set for the role that creates future objects.

A grant at one layer does not automatically grant permissions at every other layer.

## Useful commands to explain

```sql
-- View roles
\\du

-- View current connection
SELECT current_user, session_user, current_database();

-- Inspect role membership
SELECT roleid::regrole AS granted_role,
       member::regrole AS member_role
FROM pg_auth_members;

-- Show database-level privileges
SELECT datname, datacl
FROM pg_database
WHERE datname = 'admission_lab';

-- Show table grants in psql
\\dp
```

## Interview questions with short answers

**1. LOGIN vs NOLOGIN?** LOGIN roles can authenticate; NOLOGIN roles are usually permission groups.

**2. Why use group roles?** Centralized grants make onboarding, permission review and offboarding easier.

**3. What is least privilege?** Give only the minimum access needed for a task, and review it regularly.

**4. Does CONNECT grant SELECT on tables?** No. Database, schema and object privileges are separate layers.

**5. GRANT vs REVOKE?** GRANT adds a privilege or membership; REVOKE removes it. Check effective access afterward.

**6. Why avoid SUPERUSER?** It bypasses many permission controls and increases risk. Use it only for tightly controlled administration.

**7. How do you verify read-only access?** Use a separate login, run an approved SELECT, then try a prohibited write and confirm it fails as expected.

**8. What is default privilege?** A setting that determines privileges on future objects created by a particular owner role; it does not change existing objects.

**9. How do you offboard a user?** Disable or remove the login, revoke group memberships, review owned objects and active sessions, and verify the access is gone.

**10. What evidence belongs in a DBA portfolio?** Reproducible SQL, role matrix, role listing, successful permitted action, denied unauthorized action, and clear documentation—without secrets.

## Portfolio quality checklist

- [ ] SQL is ordered, commented and safe for a disposable lab.
- [ ] README tells a beginner what to do first.
- [ ] Role diagram and access matrix are included.
- [ ] Screenshots are genuine and readable.
- [ ] No password, private key, cloud credential or production data is committed.
- [ ] Explain what you personally ran and verified during interviews.
