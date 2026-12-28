"""Run against the isolated Little Lemon test database."""
import os
import mysql.connector

def main():
    connection = mysql.connector.connect(
        host=os.getenv("MYSQL_HOST", "127.0.0.1"),
        port=int(os.getenv("MYSQL_PORT", "3306")),
        user=os.getenv("MYSQL_USER", "root"),
        password=os.getenv("MYSQL_PASSWORD", ""),
        database="little_lemon_capstone",
        autocommit=True,
    )
    cursor = connection.cursor()
    def call(sql, params=()):
        cursor.execute(sql, params)
        print(cursor.fetchall())
        while cursor.nextset():
            if cursor.with_rows:
                print(cursor.fetchall())
    try:
        call("CALL GetMaxQuantity()")
        call("CALL AddBooking(%s,%s,%s,%s)", (99, "99", 99, "2022-12-10"))
        try:
            call("CALL UpdateBooking(%s,%s)", (99, "2022-12-11"))
        finally:
            call("CALL CancelBooking(%s)", (99,))
    finally:
        cursor.close()
        connection.close()

if __name__ == "__main__":
    main()
