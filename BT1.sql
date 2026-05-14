DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_current_status VARCHAR(20);
    DECLARE v_count INT;

    SELECT COUNT(*) INTO v_count
    FROM Appointments 
    WHERE appointment_id = p_appointment_id;

    IF v_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lịch hẹn không tồn tại!';
    END IF;

    SELECT status INTO v_current_status
    FROM Appointments 
    WHERE appointment_id = p_appointment_id;

    IF v_current_status != 'Pending' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Chỉ được phép hủy lịch khám đang ở trạng thái Pending!';
    END IF;

    UPDATE Appointments
    SET status = 'Cancelled',
        updated_at = CURRENT_TIMESTAMP
    WHERE appointment_id = p_appointment_id;

END //
DELIMITER ;

CALL CancelAppointment(5);