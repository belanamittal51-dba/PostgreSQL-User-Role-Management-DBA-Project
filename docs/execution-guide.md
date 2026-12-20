# Execution Guide — PostgreSQL Role and Privilege Lab

## Before starting

- Use PostgreSQL 15+; examples are designed for PostgreSQL 17.
- Connect to a disposable test server, not production.
- Keep SSH and database network access restricted.
- Review SQL scripts first. Role and grant scripts change security state.
- Use password prompts or a secrets manager; do not put passwords in Git.

## Step 1 — Connect and create the lab

Linux terminal:

```bash
sudo -iu postgres psql
```

Inside psql:

```sql
CREATE DATABASE admission_lab;
\\c admission_lab
```

If the database already exists, verify it and connect instead of creating it again.

## Step 2 — Execute core SQL

From the repository folder, run:

```bash
sudo -iu postgres psql -d admission_lab -f commands/01-role-architecture.sql
sudo -iu postgres psql -d admission_lab -f commands/02-object-privileges.sql
sudo -iu postgres psql -d admission_lab -f commands/03-verification-and-audit.sql
```

Run the revocation/offboarding exercise separately after understanding its changes:

```bash
sudo -iu postgres psql -d admission_lab -f commands/04-revoke-and-offboard.sql
```

Task-specific scripts are separate assignment exercises. Check each file's comments and database assumptions before running.

## Step 3 — Set test passwords

In psql, use the interactive password command for the chosen LOGIN role. Avoid literal passwords in SQL scripts, shell history, screenshots or repository files.

## Step 4 — Inspect roles and grants

```sql
\\du
\\l
\\dn+
\\dp
```

Check role membership and effective permissions using the catalog queries in `commands/03-verification-and-audit.sql`.

## Step 5 — Test expected outcomes

- Login as a read-only executive/reporting user; try SELECT on approved objects.
- Attempt an unapproved INSERT or UPDATE; confirm permission denied.
- Login as manager; verify only the intended write operation succeeds.
- Check the application identity has only runtime permissions.
- Revoke a test membership/grant and re-check access.

Use separate psql sessions for each account. Do not rely only on the administrator session because it can bypass normal privilege checks.

## Step 6 — Capture evidence

Save real screenshots showing command and result, for example role list, privilege matrix, approved SELECT and expected denied write. Add a brief caption stating the expected and observed behavior. Hide credentials, tokens and sensitive infrastructure details.

## Troubleshooting

- **Permission denied for database:** verify CONNECT and that the user is connecting to the correct database.
- **Permission denied for schema:** grant/check schema USAGE; table access alone is not enough.
- **Permission denied for table:** inspect table grants and group membership.
- **Sequence permission error:** check sequence privileges separately, especially for identity/serial inserts.
- **Role cannot SET to group:** review membership options and PostgreSQL version.
- **Changes don't apply to future tables:** configure default privileges for the role that creates those tables.
- **Unexpected access:** inspect inherited memberships, PUBLIC grants, ownership and elevated role attributes.

## Cleanup

For a disposable lab only, drop the database after confirming it contains no needed work. Role cleanup may require removing memberships and owned objects first. Never perform cleanup commands against production.
