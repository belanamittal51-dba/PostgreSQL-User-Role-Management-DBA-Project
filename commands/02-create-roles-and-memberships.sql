-- Run as admin. NO passwords are stored in Git.
-- Permission groups:
DO $$ BEGIN CREATE ROLE dba_operations NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE admission_read NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE admission_write NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE application_role NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE reporting_read NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE audit_read NOLOGIN; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
-- Individual accounts: no unnecessary SUPERUSER, CREATEDB, or CREATEROLE.
DO $$ BEGIN CREATE ROLE dba_operator LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE app_developer LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE app_service LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE admission_manager LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE admission_executive LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE reporting_analyst LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE audit_user LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
GRANT dba_operations TO dba_operator;
GRANT admission_read TO app_developer, admission_manager, admission_executive;
GRANT admission_write TO admission_manager;
GRANT reporting_read TO admission_manager, reporting_analyst;
GRANT application_role TO app_service;
GRANT audit_read TO audit_user;
-- Set passwords interactively with: \password role_name
