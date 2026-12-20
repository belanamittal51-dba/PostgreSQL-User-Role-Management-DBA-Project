# Execution Guide — MobaXterm / Linux / psql

## 1. Connect and check server
Connect to your EC2 Linux host in MobaXterm, then run:
```bash
cat /etc/os-release
hostname
hostname -I
psql --version
sudo systemctl status postgresql
sudo -iu postgres psql
```

## 2. Create a dedicated lab database
Inside psql, run the database setup SQL file from the repository (or create the lab database manually). Keep all role experiments inside this lab.

## 3. Run SQL files in order
From a shell in the project directory, run a file with:
```bash
sudo -iu postgres psql -d admission_db -v ON_ERROR_STOP=1 -f commands/task01-role-architecture.sql
```
Replace the filename with the next task. If a task expects a prior object, execute prerequisites first. Review SQL before executing; scripts are training examples.

## 4. Verify
Inside psql:
```sql
\\du
\\l+
\\dp
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole FROM pg_roles ORDER BY rolname;
SELECT usename, datname, client_addr, state FROM pg_stat_activity;
SELECT * FROM pg_hba_file_rules;
```

## 5. Test actual access
Open a new psql session as each sample login role and try an allowed query and a forbidden operation. Record the expected result and actual result. Use secure password setup; never put passwords into public scripts.

## 6. Evidence
Capture the terminal/psql result after each task. Redact public IPs, usernames, passwords, cloud account identifiers and any private data before uploading.

## Troubleshooting basics
- Connection refused: check service status, port, listener and firewall/security group.
- Password authentication failed: verify role LOGIN, password, database and pg_hba rule.
- Permission denied: inspect database CONNECT, schema USAGE, table/sequence privileges and role membership.
- Role cannot be dropped: it may own objects or have grants; inspect dependencies and reassign/drop ownership carefully in the lab.
