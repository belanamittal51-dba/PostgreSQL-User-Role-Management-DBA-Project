-- Task 2: Review access, then practice offboarding a login.
-- Run only in admission_lab as an administrator. Read before executing.
\set ON_ERROR_STOP on
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole
FROM pg_roles ORDER BY rolname;
SELECT member::regrole AS login_or_member, roleid::regrole AS granted_group
FROM pg_auth_members ORDER BY 1,2;
\dp admission.*
-- Example offboarding: remove an account from its permission group.
-- Uncomment only when you want to test:
-- REVOKE admission_read FROM admission_executive;
-- Then reconnect as admission_executive and verify SELECT is denied.
-- Restore for practice:
-- GRANT admission_read TO admission_executive;
-- Avoid DROP ROLE until owned objects and dependencies are checked.
