# dvd-rental-sql-capstone
DVD Rental Database — SQL Capstone Project:  PostgreSQL capstone project on the DVD Rental database covering scenario-based DDL/DML workflows, data analytics queries, and business case studies.

Project Structure

Capstone_Project_1.sql — Main SQL script organized into two sections:
Section 1: DDL & DML (Scenario-Based)
Section 2: DQL (General Analysis & Business Case Studies)

What's Covered

1. DDL & DML — Operational Scenarios
Scenario 1: New Customer Onboarding & Rental Workflow
Creating a temporary staging table (new_customer) and inserting new customer records.
Inspecting PostgreSQL sequence defaults via information_schema.columns and pg_get_serial_sequence.
Migrating staged records into the production customer table.
Recording corresponding rental and payment transactions.

Scenario 2: New Film Release & Store Inventory Setup

Inspecting custom domain constraints (YEAR) via pg_constraint and MPAA_rating types.
Creating a temporary table (new_film), inserting new movie releases, and loading them into film.
Allocating inventory copies across multiple store locations (inventory).

3. DQL — Exploratory Analysis & Case Studies
   
General Analysis:
Top 10 longest films (ORDER BY, LIMIT).
Repeat customers with more than 10 rentals (GROUP BY, HAVING, INNER JOIN).
Average rental rate grouped by MPAA rating.
Top 5 cities by customer count (multi-table joins across city, address, and customer).
Total revenue collected per staff member (SUM, COALESCE, LEFT JOIN).
Top 10 most rented films and highest-spending customer (GROUP BY functional dependency).
Unrented movies using a WHERE NOT EXISTS subquery.
Case Study 1 — Customer Behavior Analysis: Identifies loyal customers with more than 20 rentals and over $100 in total payments for targeted marketing campaigns.
Case Study 2 — Film Performance Review: Identifies up to 20 underperforming films rented fewer than 5 times to support inventory optimization decisions.

Tech Stack

Database: PostgreSQL
Dataset: PostgreSQL DVD Rental Sample Database (customer, film, inventory, rental, payment, staff, address, city)
SQL Concepts: TEMP TABLE, INSERT INTO ... SELECT, information_schema, INNER JOIN, LEFT JOIN, GROUP BY, HAVING, COALESCE, NOT EXISTS, aggregate functions (COUNT, SUM, AVG, ROUND)


How to Run

Install PostgreSQL and load the standard dvdrental sample database.
Open the database in pgAdmin or psql:
bash
psql -U postgres -d dvdrental
Run queries from Capstone_Project_1.sql section by section in your SQL query tool.

Note: Temporary tables (new_customer, new_film) exist only for the duration of your active database session, so run each scenario's steps within the same session.
