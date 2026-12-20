-- Task 01: Production-style admission application role architecture
-- Run as a PostgreSQL administrator on a LAB cluster, not production.
-- This file creates roles only (cluster-wide). Database/object grants follow in 02.
-- Fresh-lab script: role names must not already exist.

-- Group / capability roles: NOLOGIN keeps permissions separate from user identities.
CREATE ROLE admission_read     NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE admission_write    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE reporting_read     NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE application_role   NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE dba_operations     NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE admission_manager  NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE admission_executive NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE audit_read         NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;

-- Individual login roles. Set their passwords interactively after creation:
--   \\password app_service
--   \\password app_developer
--   \\password admission_mgr
--   \\password admission_exec
--   \\password reporting_analyst
--   \\password audit_user
--   \\password dba_operator
CREATE ROLE app_service       LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE app_developer    LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE admission_mgr    LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE admission_exec   LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE reporting_analyst LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE audit_user       LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE dba_operator     LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;

-- Assign identities to capability roles. Least privilege is applied in 02.
GRANT admission_read TO admission_exec, admission_mgr, app_developer;
GRANT admission_write TO admission_mgr;
GRANT reporting_read TO reporting_analyst, admission_mgr;
GRANT application_role TO app_service;
GRANT audit_read TO audit_user;
GRANT dba_operations TO dba_operator;

-- Note: dba_operations is a named work role, not a PostgreSQL superuser.
-- Add specific operational privileges only after reviewing your environment.
-- Do not grant SUPERUSER, BYPASSRLS, CREATEROLE or CREATEDB to app/service roles.
\du
