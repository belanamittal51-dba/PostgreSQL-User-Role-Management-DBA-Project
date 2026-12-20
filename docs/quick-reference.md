# Junior DBA Role & Privilege Quick Reference

| Command | Meaning |
|---|---|
| `CREATE ROLE group_name NOLOGIN;` | Create permission group |
| `CREATE ROLE user_name LOGIN;` | Create account that can connect |
| `GRANT group_name TO user_name;` | Add login to group |
| `REVOKE group_name FROM user_name;` | Remove group membership |
| `GRANT CONNECT ON DATABASE db TO role;` | Allow database connection |
| `GRANT USAGE ON SCHEMA schema TO role;` | Allow schema access |
| `GRANT SELECT ON table TO role;` | Read rows |
| `GRANT INSERT, UPDATE ON table TO role;` | Add/change rows |
| `REVOKE INSERT ON table FROM role;` | Remove write privilege |
| `\\du` | List roles and attributes |
| `\\dp` | List table privileges |
| `SELECT * FROM pg_auth_members;` | Inspect role memberships |
| `has_table_privilege('user','schema.table','SELECT')` | Check effective table privilege |

## Password safety
Use `\\password role_name` inside psql to set/change a password without putting it in SQL files or shell history. Use strong unique passwords. Never commit passwords to GitHub.
