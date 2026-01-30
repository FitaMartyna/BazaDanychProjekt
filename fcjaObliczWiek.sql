CREATE FUNCTION ObliczWiekZwierzecia (DataUrodzenia DATE)
RETURNS INTEGER
BEGIN
    DECLARE Wiek INTEGER;
    
    SET Wiek = YEAR(CURRENT_DATE) - YEAR(DataUrodzenia);

    RETURN Wiek;
END;