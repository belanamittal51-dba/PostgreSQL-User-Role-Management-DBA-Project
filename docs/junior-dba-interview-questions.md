# Junior PostgreSQL DBA Interview Questions — Role Security Project

## Core questions

**1. What is a PostgreSQL role?**  
A database identity that can own objects, log in, or receive privileges.

**2. LOGIN vs NOLOGIN?**  
LOGIN can connect as an account. NOLOGIN is commonly used as a permission group.

**3. Why use group roles?**  
Grant permissions once to a group, then add/remove people from the group. It is easier to manage and audit.

**4. What is least privilege?**  
Give each user only the access needed for their job. Avoid unnecessary SUPERUSER, CREATEDB, and CREATEROLE.

**5. Does CONNECT mean the user can read tables?**  
No. CONNECT, schema USAGE, table privileges, and sequence privileges are separate.

**6. What is GRANT?**  
It gives a role a privilege or another role's membership.

**7. What is REVOKE?**  
It removes a privilege or membership. Check other role memberships and grants to confirm the access is truly removed.

**8. How do you prove a read-only role?**  
Connect as the actual read-only user, run SELECT successfully, then try an INSERT that should fail. Capture both outputs.

**9. Why can an admin query succeed when a user query fails?**  
An admin or object owner may have rights that the regular user does not. Always test with a separate non-admin account.

**10. What is this project demonstrating?**  
A role-based security design, SQL role setup, object-level permissions, verification, safe password handling, and practical documentation.

## Interview answer template
“I built a PostgreSQL role management lab for an admission application. I separated individual LOGIN users from NOLOGIN permission groups, applied least-privilege access at database/schema/table level, and tested permitted and denied operations with separate accounts. I documented the SQL, role matrix, verification commands, and screenshots from my own lab.”

Only say you ran and verified the tasks you personally completed.
