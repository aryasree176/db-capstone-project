"""Interactive example for the MySQL booking procedures."""
import os
import mysql.connector

def main():
    db = mysql.connector.connect(
        host=os.getenv("MYSQL_HOST", "127.0.0.1"),
        port=int(os.getenv("MYSQL_PORT", "3306")),
        user=os.getenv("MYSQL_USER", "root"),
        password=os.getenv("MYSQL_PASSWORD", ""),
        database="little_lemon",
        autocommit=True,
    )
    try:
        cur = db.cursor()
        # Procedures own their transactions. Use a dedicated connection.
        start, end = "2027-01-15 18:00:00", "2027-01-15 19:30:00"
        result = cur.callproc("GetMaxQuantity", (start, end, None, 0))
        print("Largest free table:", result[3])
        result = cur.callproc("AddBooking", (2, "Test guest", start, end, 3, 0))
        booking_id = result[5]
        print("Created booking:", booking_id)
        try:
            cur.callproc("UpdateBooking", (booking_id, 2, "Test guest", start, end, 4))
            print("Updated booking")
        finally:
            cur.callproc("CancelBooking", (booking_id,))
            print("Cancelled booking")
        cur.close()
    finally:
        db.close()

if __name__ == "__main__":
    main()
