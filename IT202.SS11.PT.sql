CREATE DATABASE ss11_bt4;
USE ss11_bt4;

DELIMITER //

CREATE TABLE Patients
(
    patient_id INT,
    phone VARCHAR(15),
    total_debt DECIMAL(10,2)
);

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)
BEGIN
	-- Kịch bản 1: NULL cả ID và Phone
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Vui lòng nhập ID hoặc số điện thoại';

    ELSE

        -- Tra cứu theo ID nếu có
        IF p_patient_id IS NOT NULL THEN

            SELECT total_debt
            INTO p_total_debt
            FROM Patients
            WHERE patient_id = p_patient_id
            LIMIT 1;

        -- Nếu không có ID thì tra theo Phone
        ELSE

            SELECT total_debt
            INTO p_total_debt
            FROM Patients
            WHERE phone = p_phone
            LIMIT 1;

        END IF;

        -- Kịch bản 2: Không tìm thấy
        IF p_total_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';

        ELSE
            SET p_message = 'Tra cứu thành công';
        END IF;

    END IF;
END //
DELIMITER ;

-- chỉ truyền id
CALL GetPatientDebt(
    1,
    NULL,
    @debt,
    @msg
);

SELECT @debt, @msg;

-- chỉ truyền phone 
CALL GetPatientDebt(
    NULL,
    '0987654321',
    @debt,
    @msg
);

SELECT @debt, @msg;

-- truyền null cả 2
CALL GetPatientDebt(
    NULL,
    NULL,
    @debt,
    @msg
);

SELECT @debt, @msg;

-- truyền dữ liệu không tồn tại 
CALL GetPatientDebt(
    99999,
    NULL,
    @debt,
    @msg
);

SELECT @debt, @msg;