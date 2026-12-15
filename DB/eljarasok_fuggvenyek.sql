CREATE PROCEDURE sp_arva_autok_torlese(OUT p_torolt INT)
BEGIN
    DELETE FROM AUTO
    WHERE NOT EXISTS (SELECT 1 FROM PARKOLAS pk WHERE pk.Auto_ID = AUTO.Auto_ID)
      AND NOT EXISTS (SELECT 1 FROM BERLET b WHERE b.Auto_ID = AUTO.Auto_ID);

    SET p_torolt = ROW_COUNT();
END;

CREATE PROCEDURE sp_naplo_rogzit(IN p_admin_id INT UNSIGNED, IN p_reszletek TEXT)
BEGIN
    INSERT INTO ADMIN_NAPLOZAS (Admin_ID, Idopont, Reszletek)
    VALUES (p_admin_id, UTC_TIMESTAMP(), p_reszletek);
END;

CREATE PROCEDURE sp_kihajtas_lezar(
    IN p_parkolas_id INT UNSIGNED,
    IN p_kihajtas DATETIME,
    IN p_dij INT UNSIGNED,
    IN p_fizetve BOOLEAN,
    OUT p_eredmeny VARCHAR(30)
)
BEGIN
    UPDATE PARKOLAS
    SET Kihajtas = p_kihajtas,
        Dij = p_dij,
        Fizetve = p_fizetve
    WHERE Parkolas_ID = p_parkolas_id
      AND Kihajtas IS NULL;

    SET p_eredmeny = IF(ROW_COUNT() = 1, 'OK', 'NINCS_AKTIV_PARKOLAS');
END;

CREATE TRIGGER trg_naplo_modositas_tiltas
BEFORE UPDATE ON ADMIN_NAPLOZAS
FOR EACH ROW
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Az admin naplo nem modosithato.';

CREATE TRIGGER trg_naplo_torles_tiltas
BEFORE DELETE ON ADMIN_NAPLOZAS
FOR EACH ROW
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Az admin naplo nem torolheto.';
