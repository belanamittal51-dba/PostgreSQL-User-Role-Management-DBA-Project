# Execution Guide — PostgreSQL Junior DBA Role Lab

## Before starting
You need Linux with PostgreSQL installed, terminal access (SSH/MobaXterm), and approved PostgreSQL admin access. Use a disposable practice environment.

## 1. Check Linux and PostgreSQL
```bash
whoami
hostname
cat /etc/os-release
psql --version
sudo systemctl status postgresql
```
Amazon Linux may use a versioned service name. Check the actual installed unit before systemctl commands.

## 2. Open psql as admin and create database
```bash
sudo -iu postgres psql
```
```sql
CREATE DATABASE admission_lab;
\l
\q
```
If it exists, skip creation.

## 3. Run main script from repository folder
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/01-admission-role-management.sql
```
Read the script before running. It targets a fresh lab; duplicate role/table errors can occur on reruns.

## 4. Set login passwords interactively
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
Use strong unique passwords. Do not commit them to GitHub.

## 5. Run proof queries
```bash
sudo -iu postgres psql -d admission_lab -f commands/02-privilege-proof-and-review.sql
```
Interactive checks:
```sql
\du
\dn+
\dp admission.*
```

## 6. Test as reporting analyst
```bash
psql -h 127.0.0.1 -U reporting_analyst -d admission_lab
```
```sql
SELECT * FROM admission.students;
INSERT INTO admission.students(full_name, course) VALUES ('Permission Test', 'DBA');
```
SELECT should work; INSERT should be denied. This is expected proof.

If login fails, check password, service, port, listen address and pg_hba.conf. Do not expose PostgreSQL to the entire internet; restrict inbound access to your trusted IP/VPN.

## 7. Save evidence
Capture real command output. Hide passwords, tokens, private IPs and unrelated personal details. Follow screenshots/evidence/README.md.

## 8. Restore practice access or clean up
```sql
GRANT reporting_read TO reporting_analyst;
```
Only drop your disposable lab database when sure, while connected to another DB:
```sql
DROP DATABASE admission_lab;
```
