# Troubleshooting — PostgreSQL Role Lab

| Error / symptom | Likely reason | Check / safe fix |
|---|---|---|
| sudo permission denied | Linux account lacks admin rights | Use approved admin account or ask lab instructor |
| psql not found | Client absent or PATH issue | Check install; run psql --version |
| Cannot connect to server | Service stopped, wrong port/socket | Check systemctl and PostgreSQL service/port |
| admission_lab missing | DB not created or name mismatch | Admin psql: \l; create lab database |
| role already exists | Script rerun | Use fresh disposable DB; don't blindly drop shared roles |
| permission denied for schema | Missing schema USAGE | Admin: GRANT USAGE ON SCHEMA admission TO role_name |
| permission denied for table | Missing grant/membership | Check \dp, role membership and has_table_privilege |
| reporting INSERT denied | Expected least-privilege proof | Keep evidence; analyst is read-only |
| password authentication failed | Wrong password or auth settings | Reset using \password username; review pg_hba.conf |
| remote connection refused | Listen address, port, firewall/security group | Keep port private; allow only trusted IP/VPN |
| must be owner of table | Current role does not own object | Run owner/grants as actual owner or DBA; don't use SUPERUSER as shortcut |
| cannot drop role due dependencies | Role owns objects or has grants | Review ownership/dependencies carefully; never run DROP OWNED blindly |

Confirm your session identity:
```sql
SELECT current_user, session_user, current_database(), current_schema();
\du
\dn+
\dp admission.*
```
