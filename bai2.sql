CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    patient_id INT NULL
);
INSERT INTO Beds(bed_id, patient_id)
VALUES
(1, 1),
(2, 2),
(3, NULL),
(4, NULL),
(5, NULL);

DROP PROCEDURE IF EXISTS TransferBed;
DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;

    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    COMMIT;
END //
DELIMITER ;
CALL TransferBed(1, 5);
SELECT * FROM Beds;