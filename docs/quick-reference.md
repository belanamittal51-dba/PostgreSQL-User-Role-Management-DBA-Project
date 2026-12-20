# PostgreSQL RBAC — Junior DBA Quick Reference

Use these commands in a disposable lab. Replace names as needed; do not copy production credentials into scripts.

## Connect and inspect

```bash
sudo -iu postgres psql -d admission_lab
```

```sql
SELECT version();
SELECT current_user, session_user, current_database();
\\du
\\l
\\dn+
\\dp admission.*
```

## Create a role

```sql
-- A human/service account can log in
CREATE ROLE analyst_login LOGIN INHERIT;

-- A group role stores reusable permissions
CREATE ROLE reporting_read NOLOGIN;

-- Grant group membership to the user
GRANT reporting_read TO analyst_login;

-- Set password interactively inside psql
\\password analyst_login
```

## Grant access by layer

```sql
GRANT CONNECT ON DATABASE admission_lab TO reporting_read;
GRANT USAGE ON SCHEMA admission TO reporting_read;
GRANT SELECT ON ALL TABLES IN SCHEMA admission TO reporting_read;
```

Database CONNECT alone does not grant schema or table access. Sequence privileges may be needed for inserts. Future-object default privileges are set for the object owner and do not affect existing tables.

## Verify effective privileges

```sql
SELECT has_database_privilege('reporting_analyst','admission_lab','CONNECT');
SELECT has_schema_privilege('reporting_analyst','admission','USAGE');
SELECT has_table_privilege('reporting_analyst','admission.applicant','SELECT');
SELECT has_table_privilege('reporting_analyst','admission.applicant','UPDATE');
```

Expected reporting example: CONNECT/USAGE/SELECT = true; UPDATE = false.

## Revoke and offboard

```sql
REVOKE reporting_read FROM analyst_login;
ALTER ROLE analyst_login NOLOGIN;
```

Check role memberships, object ownership, direct grants, inherited grants, PUBLIC access, and existing sessions. REVOKE from one group does not remove another grant path.

## Troubleshoot

| Error / symptom | Check |
|---|---|
| Cannot connect to database | LOGIN, password, pg_hba.conf, database CONNECT, host/port |
| Permission denied for schema | Schema USAGE |
| Permission denied for table | Table/view ACL and group membership |
| Insert fails on sequence | Sequence USAGE/SELECT privileges |
| New table misses access | Default privileges for the table-creating owner |
| User has unexpected access | Direct grants, inherited groups, PUBLIC, object ownership, role attributes |
| REVOKE didn't remove access | Other memberships and direct grants |

## Interview one-liners

- **LOGIN:** role can authenticate.
- **NOLOGIN:** reusable role/group, cannot log in directly.
- **Least privilege:** only the access required for the job.
- **GRANT:** add permission or role membership.
- **REVOKE:** remove a permission or membership; then verify effective access.
- **SUPERUSER:** highly privileged, bypasses many normal checks; avoid for routine accounts.
