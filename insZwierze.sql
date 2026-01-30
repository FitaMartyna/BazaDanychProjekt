INSERT INTO Zwierze(IdGatunku, Imie, DataUrodzenia, Status, Szczepienia, Rasa, Plec) 
VALUES 
((Select Gatunek.IdGatunku from Gatunek where Gatunek.NazwaGatunku = 'pies'), 'Jutrzenka', '2017-07-07', 'Dostêpny', 'Tak', 'Owczarek Niemiecki', 'samica');
;