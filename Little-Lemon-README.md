# Little Lemon Database Capstone

## Contents

- LittleLemonDM.png shows the four entities and relationships from the course reference.
- ER-diagram.png and Little-Lemon.mwb include the booking and order-line tables.
- 01-schema.sql creates the MySQL 8 schema.
- 02-source-data.sql loads pseudonymized course order data.
- 03-test-tables.sql adds explicitly synthetic fixtures, including one quantity of 5.
- 04-procedures.sql defines GetMaxQuantity, ManageBooking, AddBooking, UpdateBooking and CancelBooking.
- 05-checks.sql contains verification calls.
- 06-tableau-view.sql provides a MySQL view for Tableau.
- booking_client.py and requirements.txt provide the Python client.
- Little-Lemon-analysis.twbx contains a packaged CSV-based Tableau analysis.
- LittleLemon-orders.csv contains the pseudonymized source rows.

## Setup

Run SQL files 01 through 04 in order on a fresh MySQL 8 database. Run 05-checks.sql to inspect the result. The original supplied order file has 21,000 rows and a maximum quantity of 3. The separate test fixture adds quantity 5 so GetMaxQuantity returns 5 in the test database. Remove the fixture from the analysis when reporting source totals.

The Python client uses mysql.connector with execute and fetchall. Install requirements.txt and set MYSQL_HOST, MYSQL_PORT, MYSQL_USER and MYSQL_PASSWORD as needed. Run booking_client.py against the test database after setup. It creates, updates and cancels test booking 99.

## Booking behavior

ManageBooking and AddBooking accept booking ID, customer ID, table number and date. A transaction locks the mutex row before checking availability. UpdateBooking takes a table number and new date. CancelBooking takes a table number. Both select the confirmed booking with the highest booking ID for that table. Each procedure returns a message.

## Tableau

The packaged workbook uses the supplied order data as CSV. To connect to MySQL, run 06-tableau-view.sql, then connect Tableau Desktop to the little_lemon_capstone database and select TableauOrderAnalysis. Rebuild or repoint the worksheets as needed. Save the workbook and capture screenshots after verifying the connection.

## Review

The source has repeated order IDs and delivery dates before order dates. Customer names, IDs and postal codes were pseudonymized for sharing. The project was prepared with AI assistance. Verify the SQL, model and Tableau workbook in the respective applications and follow the Coursera honor code before submitting your own work.
