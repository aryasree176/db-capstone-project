# Little Lemon database study project

A MySQL 8 database, booking procedures, Python client and Tableau analysis workbook.

## Setup

Use a fresh MySQL 8.4 database. Run SQL files 01 through 04 in order using MySQL Workbench or the mysql client. File 02 loads the course order data. File 03 inserts four illustrative dining tables. File 05 contains read-only checks. The data load is intended for a fresh database and cannot be rerun without clearing the imported tables.

Install Python dependencies with `python3 -m pip install -r python/requirements.txt`. Set MYSQL_HOST, MYSQL_PORT, MYSQL_USER and MYSQL_PASSWORD in your environment, then run `python3 python/booking_client.py`. The example creates, updates and cancels a test booking. Use a test database.

## Design

Orders are grouped by the supplied order ID. Each source row has its own order line. Location belongs to the line because postal values differ within repeated order IDs. Customer identifiers, names and postal codes have been pseudonymized for sharing. The source dates are preserved, including delivery dates that precede order dates. Monetary values are rounded to two decimal places. No currency is specified by the source.

Booking data is illustrative. GetMaxQuantity returns the largest available table capacity for a half-open time interval. ManageBooking serializes writes using a mutex row and validates capacity and overlap. AddBooking, UpdateBooking and CancelBooking call it. Direct writes can bypass these checks, so restrict application access to the procedures in a deployed system.

## Analysis

Open tableau/Little-Lemon-analysis.twbx in Tableau Desktop. It contains worksheets for sales by cuisine and country, monthly sales and quantity by course, plus an overview dashboard. The packaged CSV contains the analysis fields. Check the workbook in Tableau and connect to your MySQL instance for the database connection portion of the assessment. The MySQL Workbench model is in model/.

## Review

Inspect the SQL, model and visualizations, run the checks, and make the project your own. Coursera's honor code warns against submitting AI-created work. Verify the deliverables in your own applications and follow the course rules before submitting.
