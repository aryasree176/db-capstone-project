# Little Lemon Database Capstone

MySQL booking and order data study project.

## Files

- 01-schema.sql — relational schema and foreign keys
- 02-source-data.sql — pseudonymized course order data
- 03-test-tables.sql — example dining tables
- 04-procedures.sql — GetMaxQuantity, ManageBooking, AddBooking, UpdateBooking and CancelBooking
- 05-checks.sql — example verification queries
- Little-Lemon.mwb — MySQL Workbench model
- ER-diagram.png — entity relationships
- booking_client.py and requirements.txt — Python client
- Little-Lemon-analysis.twbx — Tableau workbook with packaged analysis data
- LittleLemon-orders.csv — pseudonymized order data

## Setup

Run SQL files 01 through 04 in order on a fresh MySQL 8 database. Run 05-checks.sql to inspect the data. The data import is intended for a fresh database.

Install Python dependencies with `python3 -m pip install -r requirements.txt`. Set MYSQL_HOST, MYSQL_PORT, MYSQL_USER and MYSQL_PASSWORD as needed, then run `python3 booking_client.py` against a test database.

## Design and analysis

The source contains repeated order IDs and varying postal codes. Each source row becomes an order line, with location stored at line level. Customer names, IDs and postal codes are pseudonymized. Source dates are preserved, including delivery dates earlier than order dates.

Bookings use illustrative dining tables. GetMaxQuantity returns the largest free table capacity for an interval. ManageBooking validates and serializes booking changes. The other booking procedures call it.

The Tableau workbook includes sales by cuisine and country, monthly sales, quantity by course and an overview dashboard. Its packaged data source is CSV. Connect Tableau to your MySQL instance to complete the database connection exercise.

## Review

This study project was created with AI assistance. Check the model and workbook in their respective applications, run the SQL and review the course honor code before submitting your own work.
