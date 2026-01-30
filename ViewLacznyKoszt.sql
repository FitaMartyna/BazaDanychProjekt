ALTER VIEW KosztyZabiegow AS
SELECT  
    Zwierze.Imie, 
    CASE 
        WHEN SUM(Zabieg.Koszt) IS NULL THEN 0 
        ELSE SUM(Zabieg.Koszt) 
    END AS LacznyKoszt
FROM Zwierze
LEFT JOIN Zabieg ON Zwierze.IdZwierzecia = Zabieg.IdZwierzecia
GROUP BY Zwierze.Imie
ORDER BY LacznyKoszt DESC;
