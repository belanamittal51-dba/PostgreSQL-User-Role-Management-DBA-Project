# PostgreSQL-User-Role-Management-DBA-Project
PostgreSQL User, Role, Privilege, Access Control, Security Auditing and Row-Level Security Practical DBA Project.


## 📌 Project Overview

This project demonstrates practical PostgreSQL Database Administration (DBA) skills related to user management, role architecture, privileges, authentication, access control, connection monitoring, security auditing, and Row-Level Security (RLS).

The project is designed around a real-world Admission Management System running in a production PostgreSQL database.

### 🎯 Project Objectives

- Design a secure PostgreSQL role architecture.
- Create group roles and individual login users.
- Implement Role-Based Access Control (RBAC).
- Configure database, schema, table, and sequence privileges.
- Manage application users and authentication.
- Understand PostgreSQL `pg_hba.conf` authentication.
- Monitor active database connections.
- Verify user privileges and role memberships.
- Implement password expiration and SCRAM authentication.
- Perform security auditing and privilege reviews.
- Implement Row-Level Security (RLS).
- Identify and fix common database security issues.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| PostgreSQL 17 | Database Server |
| Linux | Operating System |
| SQL | User, Role & Privilege Management |
| psql | PostgreSQL Command-Line Tool |
| AWS EC2 | Cloud Database Lab |
| Git & GitHub | Project Version Control |

## 📂 Project Structure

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

## 👥 Role Architecture

The project uses the following PostgreSQL roles:

| Role | Responsibility |
|---|---|
| admission_read | Read admission records |
| admission_write | Insert and update admission records |
| reporting_read | Reporting and analytics |
| application_role | Application access |
| dba_operations | Database administration |
| dba_user | DBA login |
| developer_user | Developer login |
| app_service_user | Application service login |
| admission_manager | Admission manager login |
| admission_executive | Admission executive login |
| reporting_analyst | Reporting analyst login |
| audit_user | Audit team login |

## 📋 Practical Tasks

### Task 01 – Role Architecture Design
- Design PostgreSQL role structure.
- Separate group roles and login roles.
- Apply the principle of least privilege.

### Task 02 – Login and Group Role Creation
- Create NOLOGIN group roles.
- Create individual LOGIN users.
- Configure role memberships.

### Task 03 – Admission Database Privileges
- Create admission database.
- Configure database ownership.
- Grant schema and table privileges.
- Restrict unnecessary access.

### Task 04 – Application User Management
- Create application service users.
- Grant required permissions.
- Restrict administrative privileges.

### Task 05 – Authentication Checks
- Validate user authentication.
- Check login permissions.
- Verify database connection access.

### Task 05.1 – pg_hba.conf Validation
- Understand client authentication rules.
- Validate host-based access.
- Test approved and denied connections.

### Task 06 – pg_hba.conf Configuration
- Configure client authentication.
- Apply SCRAM-SHA-256 authentication.
- Reload PostgreSQL configuration.

### Task 07 – Connection Monitoring
- Monitor active database connections.
- Identify connected users.
- Check connection status and client IP.

### Task 08 – Privilege Verification
- Verify role membership.
- Check table privileges.
- Identify excessive permissions.

### Task 09 – Password Expiry and SCRAM
- Configure password expiration.
- Understand SCRAM password authentication.
- Verify password security settings.

### Task 10 – Role Security Audit
- Audit login roles.
- Identify superuser accounts.
- Review role attributes and privileges.

### Task 11 – Row-Level Security
- Enable Row-Level Security.
- Create security policies.
- Restrict access to specific rows.

### Task 12 – Security Incident Fixes
- Identify unauthorized access.
- Remove unnecessary privileges.
- Disable compromised login accounts.
- Restore secure role configurations.

## 🚀 Project Execution

### Step 1 – Connect to PostgreSQL

```bash
sudo -u postgres psql
```

### Step 2 – Create the Admission Database

```sql
CREATE DATABASE admission_production;
```

### Step 3 – Create Group Roles

```sql
CREATE ROLE admission_read NOLOGIN;
CREATE ROLE admission_write NOLOGIN;
CREATE ROLE reporting_read NOLOGIN;
CREATE ROLE application_role NOLOGIN;
CREATE ROLE dba_operations NOLOGIN;
```

### Step 4 – Create Login Users

```sql
CREATE ROLE dba_user LOGIN;
CREATE ROLE developer_user LOGIN;
CREATE ROLE app_service_user LOGIN;
CREATE ROLE admission_manager LOGIN;
CREATE ROLE admission_executive LOGIN;
CREATE ROLE reporting_analyst LOGIN;
CREATE ROLE audit_user LOGIN;
```

**Note:** Configure strong passwords securely before allowing login. These commands create roles without passwords.

### Step 5 – Grant Role Membership

```sql
GRANT dba_operations TO dba_user;
GRANT application_role TO app_service_user;
GRANT admission_write TO admission_manager;
GRANT admission_read TO admission_executive;
GRANT reporting_read TO reporting_analyst;
GRANT reporting_read TO audit_user;
```

### Step 6 – Verify Roles

```sql
\du
```

### Step 7 – Verify Database

```sql
\l
```

### Step 8 – Check Active Connections

```sql
SELECT
    pid,
    usename,
    datname,
    client_addr,
    application_name,
    state
FROM pg_stat_activity;
```

### Step 9 – Check Current User

```sql
SELECT current_user;
```

### Step 10 – Check Database Privileges

```sql
SELECT
    grantee,
    privilege_type
FROM information_schema.role_table_grants;
```

## 🔐 Security Best Practices

- Follow the Principle of Least Privilege.
- Avoid unnecessary SUPERUSER permissions.
- Use NOLOGIN group roles.
- Use individual LOGIN accounts.
- Prefer SCRAM-SHA-256 authentication.
- Never store production passwords in GitHub.
- Restrict PostgreSQL network access.
- Review `pg_hba.conf` regularly.
- Monitor active database connections.
- Audit role memberships and permissions.
- Use Row-Level Security when required.
- Keep database backups and recovery procedures.

## 📸 Project Evidence

The screenshots folder contains practical evidence of:

- PostgreSQL role creation.
- Group role membership.
- Database privilege configuration.
- Authentication validation.
- pg_hba.conf configuration.
- Connection monitoring.
- Privilege verification.
- Security auditing.
- Row-Level Security testing.
- Security incident resolution.

## 🎓 Skills Demonstrated

- PostgreSQL User & Role Management
- Database Privilege Management
- Role-Based Access Control (RBAC)
- PostgreSQL Authentication
- pg_hba.conf Configuration
- Database Connection Monitoring
- PostgreSQL Security Auditing
- Row-Level Security
- Linux Database Administration
- Practical DBA Troubleshooting

## 👨‍💻 Author

**PostgreSQL DBA Fresher | Linux | Database Security | AWS**

## 📄 Disclaimer

This project is developed for educational and practical DBA learning purposes. Test all scripts in a development environment before applying them to production databases.
