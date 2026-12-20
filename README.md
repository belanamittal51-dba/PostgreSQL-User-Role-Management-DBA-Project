# PostgreSQL User, Role, Privilege Management & Security DBA Project

**PostgreSQL DBA Practical Project | Beginner to Junior DBA**

Learn PostgreSQL User Management, Role Management, Privileges, Authentication, Access Control, Security Auditing, and Row-Level Security through practical SQL commands.

---

## 1. Project Introduction

In a real company, many people and applications connect to the same PostgreSQL database.

Every user has different responsibilities. A DBA manages the database, a developer works with application tables, an admission executive enters student details, and a reporting analyst reads data to generate reports.

If every user receives full database access, the database becomes insecure.

This project demonstrates how a PostgreSQL DBA creates users, manages roles, grants permissions, checks authentication, monitors connections, and protects sensitive data.

**Project Goal:** Learn how to manage PostgreSQL database access securely using practical commands and simple explanations.

## 2. Project Objectives

After completing this project, you will understand how to:

- Create PostgreSQL users and roles.
- Understand LOGIN and NOLOGIN.
- Create permission groups.
- Grant and revoke privileges.
- Manage application database users.
- Understand PostgreSQL authentication.
- Configure and validate `pg_hba.conf`.
- Monitor database connections.
- Verify user permissions.
- Manage password expiration.
- Perform security audits.
- Implement Row-Level Security (RLS).
- Fix common PostgreSQL security problems.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| PostgreSQL 17 | Database management |
| Linux | Database server operating system |
| SQL | Create users, roles, and permissions |
| psql | Execute SQL commands |
| pg_hba.conf | Control client authentication |
| GitHub | Project documentation and version control |

## 4. Real-Time Company Scenario

Imagine a company running an Admission Management System.

The database stores student details, admission records, courses, fees, and reports.

Different employees need different access.

| User | Responsibility | Required Access |
|---|---|---|
| DBA | Manage database | Administrative access |
| Developer | Develop application | Required development access |
| Application Service User | Connect application to database | Application permissions |
| Admission Manager | Manage admission records | Controlled read/write |
| Admission Executive | Enter student details | Limited operational access |
| Reporting Analyst | Generate reports | Read-only access |
| Audit Team | Review database security | Controlled audit access |

**Important Security Rule:**

Never give every user SUPERUSER privileges.

Give each user only the permissions required for their job.

## 5. Project Folder Structure

```text
PostgreSQL-User-Role-Management-DBA-Project/
│
├── README.md
├── SECURITY.md
├── .gitignore
│
├── commands/
│   ├── task01-role-architecture.sql
│   ├── task02-login-and-group-roles.sql
│   ├── task03-admission-database-privileges.sql
│   ├── task04-application-user-management.sql
│   ├── task05-authentication-checks.sql
│   ├── task05-1-pg-hba-validation.sql
│   ├── task06-pg-hba-configuration.txt
│   ├── task07-connection-monitoring.sql
│   ├── task08-privilege-verification.sql
│   ├── task09-password-expiry-scram.sql
│   ├── task10-role-security-audit.sql
│   ├── task11-row-level-security.sql
│   └── task12-security-incident-fixes.sql
│
├── docs/
│   ├── project-overview.md
│   ├── role-design.md
│   ├── privilege-matrix.md
│   └── execution-guide.md
│
└── screenshots/
    └── evidence/
        └── README.md
```

## 6. Project Tasks and Commands

Each SQL file contains practical PostgreSQL DBA commands.

### Task 01 – PostgreSQL Role Architecture

**File:** `commands/task01-role-architecture.sql`

**What is a role?**

A role is an identity in PostgreSQL that can own database objects and receive permissions.

A role can represent an individual user or a group.

**Why do we use roles?**

Instead of giving permissions to every employee individually, we create permission groups and assign users to those groups.

**Command:**

```sql
CREATE ROLE admission_read NOLOGIN;
```

**Explanation:**

- `CREATE ROLE` creates a new role.
- `admission_read` is the role name.
- `NOLOGIN` means the role cannot connect directly to PostgreSQL.
- This role can be used as a permission group.

**Verify:**

```sql
\du
```

This displays the roles available in PostgreSQL.

### Task 02 – Login Roles and Group Roles

**File:** `commands/task02-login-and-group-roles.sql`

**What is a LOGIN role?**

A LOGIN role can connect to PostgreSQL using a username and authentication method.

**What is a NOLOGIN role?**

A NOLOGIN role is used to organize permissions. Users can receive its permissions through role membership.

**Commands:**

```sql
CREATE ROLE admission_read NOLOGIN;

CREATE ROLE admission_manager LOGIN;
```

**Explanation:**

- `admission_read` is a permission group.
- `admission_manager` is an individual login account.
- The login account can be granted membership in the permission group.

**Verify:**

```sql
\du
```

**Remember:**

LOGIN = User can connect.

NOLOGIN = Permission group or administrative role that cannot connect directly.

### Task 03 – Admission Database Privileges

**File:** `commands/task03-admission-database-privileges.sql`

**What is a privilege?**

A privilege is permission to perform a particular action on a database object.

Examples include CONNECT, SELECT, INSERT, UPDATE, and DELETE.

**Command:**

```sql
GRANT CONNECT ON DATABASE admission_db
TO admission_read;
```

**Explanation:**

- `GRANT` gives permission.
- `CONNECT` allows a role to connect to the database.
- `admission_db` is the database name.
- `admission_read` receives the permission.

**Why do we use it?**

A user should not automatically receive access to every database on the server.

**Verify:**

```sql
\l
```

For database privileges, use:

```sql
\l+
```

### Task 04 – Application User Management

**File:** `commands/task04-application-user-management.sql`

**Purpose:**

Create database login accounts used by applications.

**Command:**

```sql
CREATE ROLE admission_app LOGIN;
```

**Explanation:**

This creates an account that can authenticate and connect to PostgreSQL.

**Important:**

An application account should receive only the required database and table permissions.

Do not give an application account SUPERUSER access.

**Verify:**

```sql
\du
```

### Task 05 – Authentication Checks

**File:** `commands/task05-authentication-checks.sql`

**What is authentication?**

Authentication checks whether a client is allowed to connect using the configured identity and authentication method.

**Command:**

```sql
SELECT
    usename,
    client_addr,
    state
FROM pg_stat_activity;
```

**Explanation:**

- `pg_stat_activity` shows PostgreSQL sessions.
- `usename` displays the connected database user.
- `client_addr` displays the client IP address.
- `state` displays the session state.

**Why do we use it?**

A DBA can identify connected users and investigate connection problems.

### Task 05.1 – pg_hba.conf Validation

**File:** `commands/task05-1-pg-hba-validation.sql`

**Purpose:**

Check whether PostgreSQL authentication configuration contains errors.

**Command:**

```sql
SELECT *
FROM pg_hba_file_rules;
```

**Explanation:**

This system view displays the parsed authentication rules from `pg_hba.conf`.

It helps identify invalid configuration lines.

**Why do we use it?**

Incorrect authentication configuration can prevent users from connecting to PostgreSQL.

### Task 06 – pg_hba.conf Configuration

**File:** `commands/task06-pg-hba-configuration.txt`

**What is pg_hba.conf?**

`pg_hba.conf` is the PostgreSQL client authentication configuration file.

It controls:

- Which clients can connect.
- Which database they can access.
- Which database user they can use.
- Which authentication method is required.

**Example:**

```text
host    admission_db    admission_manager    192.168.1.10/32    scram-sha-256
```

**Explanation:**

| Value | Meaning |
|---|---|
| host | TCP/IP connection |
| admission_db | Database name |
| admission_manager | Database user |
| 192.168.1.10/32 | One specific client IP |
| scram-sha-256 | Password authentication method |

**Important:**

Replace the example IP with the actual authorized client IP.

After modifying the file, reload PostgreSQL configuration and test the connection.

### Task 07 – Connection Monitoring

**File:** `commands/task07-connection-monitoring.sql`

**Purpose:**

Monitor database connections and identify connected users.

**Command:**

```sql
SELECT
    usename,
    datname,
    client_addr,
    state
FROM pg_stat_activity;
```

**Explanation:**

- `usename` shows the connected user.
- `datname` shows the connected database.
- `client_addr` shows the client IP.
- `state` shows the connection status.

**Why do we use it?**

A DBA uses this query to monitor connections and troubleshoot database access issues.

### Task 08 – Privilege Verification

**File:** `commands/task08-privilege-verification.sql`

**Purpose:**

Check which users and roles have permissions on database tables.

**Command:**

```sql
SELECT
    grantee,
    table_schema,
    table_name,
    privilege_type
FROM information_schema.table_privileges;
```

**Explanation:**

- `grantee` identifies the role receiving the permission.
- `table_schema` identifies the schema.
- `table_name` identifies the table.
- `privilege_type` identifies the permission.

**Why do we use it?**

A DBA can check whether users have the correct access or unnecessary privileges.

### Task 09 – Password Expiry and SCRAM Security

**File:** `commands/task09-password-expiry-scram.sql`

**Purpose:**

Understand PostgreSQL password security and password expiration.

**Command:**

```sql
ALTER ROLE admission_manager
VALID UNTIL '2027-12-31';
```

**Explanation:**

- `ALTER ROLE` modifies an existing role.
- `admission_manager` is the role being modified.
- `VALID UNTIL` sets the expiration date for password authentication.

**What is SCRAM-SHA-256?**

SCRAM-SHA-256 is a secure password authentication method supported by PostgreSQL.

It helps protect password authentication against certain attacks.

**Important:**

Password expiration does not automatically disable every possible authentication method or session. Existing connections may remain active.

### Task 10 – Role Security Audit

**File:** `commands/task10-role-security-audit.sql`

**Purpose:**

Identify roles with powerful administrative privileges.

**Command:**

```sql
SELECT
    rolname,
    rolsuper,
    rolcreaterole,
    rolcreatedb,
    rolreplication,
    rolcanlogin
FROM pg_roles;
```

**Explanation:**

| Column | Meaning |
|---|---|
| rolname | Role name |
| rolsuper | SUPERUSER privilege |
| rolcreaterole | Can create roles |
| rolcreatedb | Can create databases |
| rolreplication | Replication privilege |
| rolcanlogin | Can log in |

**Why do we use it?**

A DBA can review accounts and identify unnecessary administrative privileges.

### Task 11 – Row-Level Security (RLS)

**File:** `commands/task11-row-level-security.sql`

**What is RLS?**

Row-Level Security controls which rows a user can view, insert, update, or delete.

**Command:**

```sql
ALTER TABLE admission_records
ENABLE ROW LEVEL SECURITY;
```

**Explanation:**

This enables Row-Level Security on the table.

**Real-Time Example:**

An admission executive from the Bhubaneswar branch should not automatically access admission records belonging to another branch.

RLS can enforce these restrictions using policies.

**Important:**

Enabling RLS alone does not create a complete access restriction policy. You must create appropriate policies and test access with the intended user.

Table owners and SUPERUSER roles may bypass RLS unless additional protections are applied.

### Task 12 – Security Incident Fixes

**File:** `commands/task12-security-incident-fixes.sql`

**Purpose:**

Practice identifying and fixing common PostgreSQL security problems.

Examples:

- Unnecessary SUPERUSER privileges.
- Excessive table permissions.
- Incorrect role membership.
- Unauthorized database access.
- Improper application account permissions.

**Command:**

```sql
ALTER ROLE admission_manager NOSUPERUSER;
```

**Explanation:**

This removes the SUPERUSER attribute from the role.

It does not automatically remove other privileges.

**Why do we use it?**

To reduce unnecessary administrative access and improve database security.

## 7. How to Execute the Project

### Step 1 – Connect to PostgreSQL

```bash
sudo -u postgres psql
```

**Explanation:**

- `sudo` runs a command with elevated operating system privileges.
- `-u postgres` runs the command as the PostgreSQL operating system account.
- `psql` opens the PostgreSQL command-line client.

### Step 2 – Create the Project Database

```sql
CREATE DATABASE admission_db;
```

**Explanation:**

Creates a new database named `admission_db`.

### Step 3 – Connect to the Database

```sql
\c admission_db
```

**Explanation:**

Connects your current psql session to the admission database.

### Step 4 – Execute SQL Files

From the Linux terminal:

```bash
psql -U postgres -d admission_db \
-f commands/task01-role-architecture.sql
```

**Explanation:**

- `psql` starts the PostgreSQL command-line client.
- `-U postgres` specifies the database user.
- `-d admission_db` specifies the database.
- `-f` executes commands from a SQL file.

**Important:**

Run commands in the correct order because later tasks depend on roles, tables, and permissions created in earlier tasks.

### Step 5 – Verify Roles

```sql
\du
```

Displays PostgreSQL roles and their attributes.

### Step 6 – Verify Databases

```sql
\l
```

Displays available PostgreSQL databases.

### Step 7 – Verify Table Privileges

```sql
\dp
```

Displays privileges on tables and related objects in the current database.

### Step 8 – Exit PostgreSQL

```sql
\q
```

Exits the PostgreSQL command-line client.

## 8. Project Execution Order

| Order | Task | Purpose |
|---|---|---|
| 1 | Task 01 | Understand role architecture |
| 2 | Task 02 | Create login and group roles |
| 3 | Task 03 | Configure database privileges |
| 4 | Task 04 | Manage application users |
| 5 | Task 05 | Check authentication and sessions |
| 6 | Task 05.1 | Validate pg_hba.conf |
| 7 | Task 06 | Configure client authentication |
| 8 | Task 07 | Monitor database connections |
| 9 | Task 08 | Verify privileges |
| 10 | Task 09 | Understand password security |
| 11 | Task 10 | Audit role security |
| 12 | Task 11 | Implement Row-Level Security |
| 13 | Task 12 | Fix security problems |

## 9. Expected Learning Outcomes

After completing this project, a fresher or junior DBA should be able to:

- Create and manage PostgreSQL users.
- Understand LOGIN and NOLOGIN roles.
- Design practical role architectures.
- Grant and revoke database permissions.
- Manage application access.
- Understand PostgreSQL authentication.
- Configure pg_hba.conf.
- Monitor database connections.
- Verify user privileges.
- Perform security audits.
- Implement Row-Level Security.
- Troubleshoot common database access problems.

## 10. Project Evidence

Save actual command execution and verification screenshots in:

`screenshots/evidence/`

Recommended screenshots:

1. PostgreSQL version verification.
2. Role architecture creation.
3. Login and group role creation.
4. Database privilege configuration.
5. Authentication checks.
6. pg_hba.conf configuration.
7. Connection monitoring.
8. Privilege verification.
9. Password security.
10. Role security audit.
11. Row-Level Security.
12. Security incident correction.

Screenshots should show successful execution and actual verification results.

## 11. PostgreSQL DBA Security Best Practices

- Never give SUPERUSER privileges to normal application users.
- Use NOLOGIN roles for permission groups.
- Use individual login accounts for employees.
- Follow the principle of least privilege.
- Use SCRAM-SHA-256 authentication where appropriate.
- Restrict remote connections to trusted IP addresses.
- Never store real passwords in public GitHub repositories.
- Review role memberships and permissions regularly.
- Revoke unnecessary privileges.
- Test security changes in a development environment.
- Verify all configuration changes.

## 12. Important Notes

This project is designed for PostgreSQL DBA beginners and junior administrators.

Execute commands in a test or development environment first.

Some commands require PostgreSQL superuser privileges.

Configuration changes may require a reload or restart depending on the setting.

Always verify the result after executing each task.

**Remember:** A DBA should understand what a command does, why it is required, how to execute it, and how to verify its result.

## 13. Author

**PostgreSQL DBA Practical Learning Project**

Topics:

PostgreSQL Administration | Linux | SQL | User Management | Role Management | Security | Access Control | Authentication | Auditing | Row-Level Security

## 14. GitHub Repository

**Repository Name:**

`PostgreSQL-User-Role-Management-DBA-Project`

This project demonstrates practical PostgreSQL DBA knowledge and provides a foundation for understanding database security in real-world company environments.

---

**Learning Goal:** Understand every command, know why it is used, execute it safely, and verify the result like a junior PostgreSQL DBA.

