# Step-by-step practical guide (Junior DBA)

## Before you start
Use a disposable Linux VM/EC2 lab only. PostgreSQL 15+ and a PostgreSQL administrator account are needed. Keep your SSH private key and passwords private.

## Task 1 — Confirm environment
Run in Linux terminal:
```bash
hostname
cat /etc/os-release
psql --version
sudo systemctl status postgresql --no-pager
```
Service names can vary by package/version. If status says unit not found, run `sudo systemctl list-units '*postgres*'` and use the installed unit name.

## Task 2 — Create lab database
```bash
sudo -iu postgres psql
```
At `postgres=#`:
```sql
CREATE DATABASE admission_lab;
\l
\q
```
If it already exists, skip CREATE DATABASE.

## Task 3 — Run Task 1 SQL from the repository folder
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/01-admission-role-management.sql
```
This creates sample tables, NOLOGIN permission groups, LOGIN accounts, role memberships and grants.

## Task 4 — Set passwords privately
```bash
sudo -iu postgres psql
\password app_developer
\password app_service
\password admission_manager
\password admission_executive
\password reporting_analyst
\password audit_user
\password dba_operator
\q
```
Type a different strong password at each prompt. Passwords are not echoed. Never put them in SQL files, README, terminal history or screenshots.

## Task 5 — Verify role setup
```bash
sudo -iu postgres psql -d admission_lab
```
Inside:
```sql
\du
\dn+
\dp admission.*
SELECT rolname, rolcanlogin, rolsuper FROM pg_roles ORDER BY rolname;
SELECT has_table_privilege('reporting_analyst','admission.students','SELECT');
SELECT has_table_privilege('reporting_analyst','admission.students','INSERT');
\q
```
Expected: analyst SELECT = true; analyst INSERT = false. Catalog checks help, but testing as the actual login is stronger proof.

## Task 6 — Test actual login
```bash
psql -U reporting_analyst -d admission_lab -h 127.0.0.1
```
Inside:
```sql
SELECT * FROM admission.students;
INSERT INTO admission.students(full_name,course) VALUES ('Denied Test','SQL');
\q
```
Expected: SELECT works; INSERT should return permission denied. Type password only at the prompt. If remote login is needed, confirm listen address, port, and a narrow pg_hba.conf rule for your lab source IP.

## Task 7 — Access review / offboarding
Read `commands/02-access-review-and-revoke.sql`, then run:
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/02-access-review-and-revoke.sql
```
Uncomment the example REVOKE line only to test it; run, reconnect as the target account, verify denied access, then restore membership with GRANT.

## Task 8 — Capture proof
Save genuine PNG screenshots in `screenshots/evidence/` using the naming list in its README. Hide passwords, private-key paths, credentials, sensitive IP/account details and real personal data.

## Troubleshooting
- Database missing: create `admission_lab` first; confirm the database name.
- Schema permission denied: verify schema USAGE and group membership.
- Table permission denied: inspect `\\dp` and grants.
- Login fails: confirm LOGIN, password, server host/port, and pg_hba.conf access.
- Script stops: read the first error and fix it before rerunning. Don't ignore errors.
