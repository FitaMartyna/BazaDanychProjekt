CREATE TRIGGER SprawdzPojemnoscObiektu
BEFORE INSERT ON Przebywanie
REFERENCING NEW AS nowe_przebywanie
FOR EACH ROW
BEGIN
    DECLARE pojemnosc_obiektu INTEGER;
    DECLARE liczba_zwierzat INTEGER;
    
    -- Pobierz pojemnoœæ obiektu
    SELECT Pojemnosc INTO pojemnosc_obiektu
    FROM Obiekt
    WHERE IdObiektu = nowe_przebywanie.IdObiektu;
    
    -- Policz liczbê zwierz¹t w obiekcie
    SELECT COUNT(*) INTO liczba_zwierzat
    FROM Przebywanie
    WHERE IdObiektu = nowe_przebywanie.IdObiektu;
    
    IF liczba_zwierzat >= pojemnosc_obiektu THEN
        RAISERROR 45000 'Obiekt jest pe³ny! Nie mo¿na dodaæ wiêcej zwierz¹t.';
    END IF;
END;