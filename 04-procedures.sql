USE little_lemon_capstone;
DELIMITER $$
CREATE PROCEDURE GetMaxQuantity()
READS SQL DATA
BEGIN
  SELECT MAX(Quantity) AS `Max Quantity in Order` FROM OrderLines;
END$$
CREATE PROCEDURE ManageBooking(IN p_id INT, IN p_customer VARCHAR(40),
 IN p_table INT, IN p_date DATE)
MODIFIES SQL DATA
BEGIN
  DECLARE v_lock INT DEFAULT NULL;
  DECLARE v_count INT DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  SELECT MutexID INTO v_lock FROM BookingMutex WHERE MutexID=1 FOR UPDATE;
  IF v_lock IS NULL OR p_id IS NULL OR p_date IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid booking details';
  END IF;
  SELECT COUNT(*) INTO v_count FROM Customers WHERE CustomerID=p_customer;
  IF v_count=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Customer not found'; END IF;
  SELECT COUNT(*) INTO v_count FROM RestaurantTables WHERE TableNumber=p_table;
  IF v_count=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Table not found'; END IF;
  SELECT COUNT(*) INTO v_count FROM Bookings
  WHERE TableNumber=p_table AND BookingDate=p_date AND Status='confirmed';
  IF v_count>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Table already reserved'; END IF;
  INSERT INTO Bookings VALUES(p_id,p_customer,p_table,p_date,'confirmed');
  COMMIT;
  SELECT CONCAT('Booking confirmed: ',p_id) AS Message;
END$$
CREATE PROCEDURE AddBooking(IN p_id INT, IN p_customer VARCHAR(40), IN p_table INT, IN p_date DATE)
BEGIN
  CALL ManageBooking(p_id,p_customer,p_table,p_date);
END$$
CREATE PROCEDURE UpdateBooking(IN p_table INT, IN p_new_date DATE)
MODIFIES SQL DATA
BEGIN
  DECLARE v_lock INT DEFAULT NULL;
  DECLARE v_id INT DEFAULT NULL;
  DECLARE v_conflict INT DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT MutexID INTO v_lock FROM BookingMutex WHERE MutexID=1 FOR UPDATE;
  IF v_lock IS NULL OR p_new_date IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid date'; END IF;
  SELECT MAX(BookingID) INTO v_id FROM Bookings WHERE TableNumber=p_table AND Status='confirmed';
  IF v_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking not found'; END IF;
  SELECT COUNT(*) INTO v_conflict FROM Bookings WHERE TableNumber=p_table AND BookingDate=p_new_date
    AND Status='confirmed' AND BookingID<>v_id;
  IF v_conflict>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Table already reserved'; END IF;
  UPDATE Bookings SET BookingDate=p_new_date WHERE BookingID=v_id;
  COMMIT;
  SELECT CONCAT('Booking updated: ',v_id) AS Message;
END$$
CREATE PROCEDURE CancelBooking(IN p_table INT)
MODIFIES SQL DATA
BEGIN
  DECLARE v_lock INT DEFAULT NULL;
  DECLARE v_id INT DEFAULT NULL;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT MutexID INTO v_lock FROM BookingMutex WHERE MutexID=1 FOR UPDATE;
  IF v_lock IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking lock missing'; END IF;
  SELECT MAX(BookingID) INTO v_id FROM Bookings WHERE TableNumber=p_table AND Status='confirmed';
  IF v_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking not found'; END IF;
  UPDATE Bookings SET Status='cancelled' WHERE BookingID=v_id;
  COMMIT;
  SELECT CONCAT('Booking cancelled: ',v_id) AS Message;
END$$
DELIMITER ;
