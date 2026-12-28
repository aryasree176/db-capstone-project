# Little Lemon Database Capstone

MySQL database and booking study project.

## Project files

- LittleLemonDM.png — reference entities and relationships
- ER-diagram.png and Little-Lemon.mwb — complete database model
- 01-schema.sql — creates Customers, MenuItems, Menus, Orders, OrderLines, RestaurantTables and Bookings
- 02-source-data.sql — pseudonymized course order data
- 03-test-tables.sql — clearly labeled synthetic test fixtures
- 04-procedures.sql — GetMaxQuantity, ManageBooking, AddBooking, UpdateBooking and CancelBooking
- 05-checks.sql — verification queries
- 06-tableau-view.sql — MySQL view for Tableau
- booking_client.py and requirements.txt — Python client
- Little-Lemon-analysis.twbx — packaged CSV-based Tableau analysis
- Little-Lemon-README.md — setup and limitations

## Setup

Run SQL files 01 through 04 on a fresh MySQL 8 database, then run 05-checks.sql. The supplied CSV has 21,000 rows and a maximum quantity of 3. The separate test fixture adds a synthetic quantity of 5 for the rubric check. The Tableau view excludes that fixture.

Install mysql-connector-python using requirements.txt. Configure MYSQL_HOST, MYSQL_PORT, MYSQL_USER and MYSQL_PASSWORD, then run booking_client.py against the test database. It creates, updates and cancels booking 99.

## Booking behavior

ManageBooking checks availability under a transaction lock. AddBooking calls it and returns a confirmation. UpdateBooking takes a table number and new date. CancelBooking takes a table number. Both operate on the confirmed booking with the highest ID for that table.

## Tableau and verification

Run 06-tableau-view.sql and connect Tableau Desktop to the little_lemon_capstone database and TableauOrderAnalysis view. The included workbook uses packaged CSV data. Repoint and verify the worksheets in Tableau Desktop for the live database exercise. SQL execution and opening the model and workbook in their desktop applications still need verification.

This study project was prepared with AI assistance. Review the Coursera honor code and complete your own verification before submitting.
