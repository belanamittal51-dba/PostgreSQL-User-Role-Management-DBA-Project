# Junior PostgreSQL DBA Learning Path — Role & Access Security

1. **Identity:** What is a role? Explain LOGIN vs NOLOGIN.
2. **Groups:** Why grant permissions to groups instead of every user?
3. **Database access:** CONNECT is separate from ownership and table privileges.
4. **Schema:** USAGE lets a role access objects in a schema; it does not automatically grant table SELECT.
5. **Tables:** SELECT, INSERT, UPDATE and DELETE are separate permissions.
6. **Sequences:** Identity/serial inserts may need sequence privileges.
7. **Membership:** GRANT a group to a login; REVOKE it during offboarding.
8. **Least privilege:** Normal app/business logins should not be SUPERUSER.
9. **Proof:** Test using the real account, not only the postgres administrator.
10. **Interview practice:** Describe one allowed action, one denied action, how you proved both, and how you remove access.

## Common interview questions
- Why create NOLOGIN group roles?
- Does schema USAGE mean SELECT on all tables? (No.)
- What is GRANT vs REVOKE?
- How do you check role membership?
- How do you prove a reporting user cannot write?
- Why should an application login not be SUPERUSER?
- What steps do you take when offboarding a user?
