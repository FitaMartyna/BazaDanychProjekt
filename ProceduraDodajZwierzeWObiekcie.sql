ALTER PROCEDURE DodajZwierzeWObiekcie (
    IN p_Imie CHAR(50),
    IN p_IdGatunku INTEGER,
    IN p_DataUrodzenia DATE,
    IN p_Status CHAR(30),
    IN p_Szczepienia CHAR(5),
    IN p_Rasa CHAR(50),
    IN p_Plec CHAR(15),
    IN p_IdObiektu INTEGER
)
BEGIN
    DECLARE max_pojemnosc INTEGER;
    DECLARE obecna_liczba_zwierzat INTEGER;
    DECLARE id_nowe_zwierze INTEGER;

    SELECT Pojemnosc INTO max_pojemnosc FROM Obiekt WHERE IdObiektu = p_IdObiektu;

    SELECT COUNT(P.IdZwierzecia) INTO obecna_liczba_zwierzat
    FROM Zwierze Z
    JOIN Przebywanie P ON Z.IdZwierzecia = P.IdZwierzecia
    WHERE P.IdObiektu = p_IdObiektu;

    IF obecna_liczba_zwierzat >= max_pojemnosc THEN
        RETURN;
    END IF;

    INSERT INTO Zwierze (Imie, IdGatunku, DataUrodzenia, Status, Szczepienia, Rasa, Plec)
    VALUES (p_Imie, p_IdGatunku, p_DataUrodzenia, p_Status, p_Szczepienia, p_Rasa, p_Plec);

    SELECT TOP 1 IdZwierzecia INTO id_nowe_zwierze
    FROM Zwierze
    WHERE Imie = p_Imie
    AND IdGatunku = p_IdGatunku
    ORDER BY IdZwierzecia DESC;

    INSERT INTO Przebywanie(IdZwierzecia, IdObiektu)
    VALUES (id_nowe_zwierze, p_IdObiektu);

END;
