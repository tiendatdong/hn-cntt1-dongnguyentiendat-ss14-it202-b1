DELIMITER //

CREATE PROCEDURE PayHospitalFee(IN p_patient_id INT, IN p_amount DECIMAL(18,2))
BEGIN
start transaction;
-- Buớc 1: Trừ tien trong vi
UPDATE Wallets SET balance = balance - p_amount WHERE patient_id = p_patient_id;

-- Gia lộp sự cổ hệ thống bát ngờ xảy ra tại dây (Cúp diện, rot mang ... )
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loi: Hệ thong gap su co mang dot ngot!';

-- Bước 2: Giảm trừ công nợ (Lệnh này không kịp chạy)
UPDATE Patient_Invoices SET total_due = total_due - p_amount WHERE patient_id = p_patient_id;
commit;
END //

DELIMITER ;