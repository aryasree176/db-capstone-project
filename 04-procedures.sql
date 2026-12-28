USE little_lemon;
DELIMITER $$
CREATE PROCEDURE GetMaxQuantity(
  IN p_start DATETIME, IN p_end DATETIME, IN p_exclude INT,
  OUT p_max INT
)
READS SQL DATA
BEGIN
  IF p_start IS NULL OR p_end IS NULL OR p_end <= p_start THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid time interval';
  END IF;
  SELECT COALESCE(MAX(t.capacity),0) INTO p_max
  FROM dining_table t
  WHERE NOT EXISTS (
    SELECT 1 FROM booking b
    WHERE b.table_id=t.table_id AND b.status='confirmed'
      AND b.start_at < p_end AND b.end_at > p_start
      AND (p_exclude IS NULL OR b.booking_id <> p_exclude)
  );
END$$

CREATE PROCEDURE ManageBooking(
  IN p_action VARCHAR(10), IN p_id INT, IN p_table INT,
  IN p_guest VARCHAR(150), IN p_start DATETIME, IN p_end DATETIME,
  IN p_size INT, OUT p_result INT
)
MODIFIES SQL DATA
BEGIN
  DECLARE v_lock INT;
  DECLARE v_capacity INT DEFAULT NULL;
  DECLARE v_conflicts INT DEFAULT 0;
  DECLARE v_exists INT DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  SELECT mutex_id INTO v_lock FROM booking_mutex WHERE mutex_id=1 FOR UPDATE;
  IF v_lock IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking mutex missing';
  END IF;
  IF p_action NOT IN ('ADD','UPDATE','CANCEL') OR p_action IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Unknown booking action';
  END IF;
  IF p_action IN ('UPDATE','CANCEL') THEN
    SELECT COUNT(*) INTO v_exists FROM booking
    WHERE booking_id=p_id AND status='confirmed';
    IF v_exists=0 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Confirmed booking not found';
    END IF;
  END IF;
  IF p_action='CANCEL' THEN
    UPDATE booking SET status='cancelled' WHERE booking_id=p_id;
    SET p_result=p_id;
  ELSE
    IF p_start IS NULL OR p_end IS NULL OR p_end<=p_start
       OR p_size IS NULL OR p_size<1 OR p_guest IS NULL OR CHAR_LENGTH(TRIM(p_guest))=0 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid booking details';
    END IF;
    SELECT MAX(capacity) INTO v_capacity FROM dining_table WHERE table_id=p_table;
    IF v_capacity IS NULL OR p_size>v_capacity THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Table missing or capacity exceeded';
    END IF;
    SELECT COUNT(*) INTO v_conflicts FROM booking
    WHERE table_id=p_table AND status='confirmed'
      AND start_at<p_end AND end_at>p_start
      AND (p_action='ADD' OR booking_id<>p_id);
    IF v_conflicts>0 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Table is already booked';
    END IF;
    IF p_action='ADD' THEN
      INSERT INTO booking(table_id,guest_name,start_at,end_at,party_size,status)
      VALUES(p_table,p_guest,p_start,p_end,p_size,'confirmed');
      SET p_result=LAST_INSERT_ID();
    ELSE
      UPDATE booking SET table_id=p_table,guest_name=p_guest,
        start_at=p_start,end_at=p_end,party_size=p_size
      WHERE booking_id=p_id;
      SET p_result=p_id;
    END IF;
  END IF;
  COMMIT;
END$$

CREATE PROCEDURE AddBooking(
  IN p_table INT, IN p_guest VARCHAR(150), IN p_start DATETIME,
  IN p_end DATETIME, IN p_size INT, OUT p_id INT
)
BEGIN
  CALL ManageBooking('ADD',NULL,p_table,p_guest,p_start,p_end,p_size,p_id);
END$$
CREATE PROCEDURE UpdateBooking(
  IN p_id INT, IN p_table INT, IN p_guest VARCHAR(150), IN p_start DATETIME,
  IN p_end DATETIME, IN p_size INT
)
BEGIN
  DECLARE v_id INT;
  CALL ManageBooking('UPDATE',p_id,p_table,p_guest,p_start,p_end,p_size,v_id);
END$$
CREATE PROCEDURE CancelBooking(IN p_id INT)
BEGIN
  DECLARE v_id INT;
  CALL ManageBooking('CANCEL',p_id,NULL,NULL,NULL,NULL,NULL,v_id);
END$$
DELIMITER ;
