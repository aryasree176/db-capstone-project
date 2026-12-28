USE little_lemon_capstone;
CALL GetMaxQuantity();
SELECT * FROM Bookings;
-- Run booking changes in a test database, one call at a time.
-- CALL AddBooking(99,'99',99,'2022-12-10');
-- CALL ManageBooking(100,'99',99,'2022-12-10'); -- rejects duplicate
-- CALL UpdateBooking(99,'2022-12-11');
-- CALL CancelBooking(99);
