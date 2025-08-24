-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/scripts/setup.sql
-- Run all scripts in order
-- =============================================================================
-- Master setup script for the Employee Management System
--
-- Author:      Harry Joseph-- Date:        (2025-0824)
--
-- Description:
-- This script runs all necessary SQL scripts to build and populate the
-- database schema. It creates tables, procedures, functions, triggers,
-- views, and inserts sample data.
--
-- Usage:
-- Run this script from SQL*Plus or SQLcl: @setup.sql
-- =============================================================================

-- Stop executing the script immediately if any command fails
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK;

-- Spool output to a log file for review
SPOOL setup.log

PROMPT >> Starting database setup...
PROMPT >> 1. Creating schema (tables and sequences)...
@c:/Users/Owner/employee-management-oracle/database/schema.sql
PROMPT >> 2. Compiling procedures...
@c:/Users/Owner/employee-management-oracle/database/procedures.sql
PROMPT >> 3. Compiling functions...
@c:/Users/Owner/employee-management-oracle/database/functions.sql
PROMPT >> 4. Creating triggers...
@c:/Users/Owner/employee-management-oracle/database/triggers.sql
PROMPT >> 5. Creating views...
@c:/Users/Owner/employee-management-oracle/database/views.sql
PROMPT >> 6. Inserting sample data...
@c:/Users/Owner/employee-management-oracle/database/sample_data.sql

PROMPT 🚀 Setup complete! Your Employee Management System is ready. See setup.log for details.

SPOOL OFF
EXIT;