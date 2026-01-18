#Stworzenie sekwencji z liczbami od 1 do 12 co dwa
CREATE OR REPLACE SEQUENCE wypisz
START WITH 1
INCREMENT BY 2
MAXVALUE 12
CYCLE;
#stworzenie tabeli testowej na ktorej jest wykorzystana sekwanecja
CREATE OR REPLACE TABLE `test_sekwencja` (
	`id` INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`liczba` INT(11)NOT NULL,
	`nazwa` VARCHAR(30) NOT NULL DEFAULT '0' COLLATE 'utf8mb4_uca1400_ai_ci'
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;
#wykorzystanie insert ignore oraz sekwencji a potem wyswietlenie i usuniecie tabeli
INSERT IGNORE INTO test_sekwencja(id,liczba,nazwa) VALUES(NULL,NEXT VALUE FOR wypisz,"cos");
SELECT * FROM test_sekwencja;
DROP TABLE test_sekwencja;
#stworzenie testowej tabeli z indeksem stworzonym z dwoch kolumn a potem jej usunięcie
CREATE TABLE `test_indeks` (
	`id` INT NOT NULL,
	`imię` VARCHAR(30) NOT NULL,
	`nazwisko` VARCHAR(30) NOT NULL,
	UNIQUE INDEX `imię_nazwisko` (`imię`, `nazwisko`),
	PRIMARY KEY (`id`)
)
COLLATE='utf8mb4_uca1400_ai_ci'
;
DROP TABLE test_indeks;
DROP SEQUENCE wypisz;

# Wyświetlenie wszystkich zamówień, ich daty oraz nazwiska klienta. 
# Dołączono łączną wartość zamówienia.
SELECT k.nazwisko, z.id, z.data_zamowienia, z.laczna_wartosc
FROM zamowienia z
JOIN klienci k ON z.id_klienta = k.id
ORDER BY z.data_zamowienia DESC;

# Podsumowanie dla każdego klienta: liczba złożonych zamówień oraz łączna wartość zamówień.
# Filtrowanie tylko tych klientów, którzy złożyli więcej niż 5 zamówień.
SELECT k.nazwisko, COUNT(z.id) AS liczba_zamowien, SUM(z.laczna_wartosc) AS laczna_wartosc
FROM zamowienia z
JOIN klienci k ON z.id_klienta = k.id
GROUP BY k.nazwisko
HAVING COUNT(z.id) > 5
ORDER BY laczna_wartosc DESC;

# Średnia cena produktów dla każdego dostawcy. 
# Wyniki pogrupowane są według nazwy dostawcy.
SELECT d.nazwa AS dostawca, AVG(p.cena) AS srednia_cena
FROM produkty p
JOIN produkty_dostawcow pd ON p.id = pd.id_produktu
JOIN dostawcy d ON pd.id_dostawcy = d.id
GROUP BY d.nazwa;

# Lista pracowników przypisanych do więcej niż jednego dostawcy.
# Zliczanie liczby dostawców, do których dany pracownik jest przypisany.
SELECT p.imie, p.nazwisko, COUNT(pd.id_dostawcy) AS liczba_dostawcow
FROM pracownicy p
JOIN pracownicy_dostawcow pd ON p.id = pd.id_pracownika
GROUP BY p.id
HAVING COUNT(pd.id_dostawcy) > 1;

# Lista klientów, którzy złożyli swoje pierwsze zamówienie w marcu 2025 roku.
SELECT k.nazwisko, k.imie, z.data_zamowienia
FROM klienci k
JOIN zamowienia z ON k.id = z.id_klienta
WHERE z.czy_pierwsze_zamowienie = 1
AND MONTH(z.data_zamowienia) = 3
AND YEAR(z.data_zamowienia) = 2025;

#Lista produktów zamówionych w każdym zamówieniu, z liczbą zamówień, w których występują.
SELECT p.nazwa, COUNT(ez.id_zamowienia) AS liczba_zamowien
FROM produkty p
JOIN elementy_zamowienia ez ON p.id = ez.id_produktu
GROUP BY p.nazwa
ORDER BY liczba_zamowien DESC;

# Lista dostawców, którzy dostarczyli produkty o łącznej wartości powyżej 10 000 zł.
# Obliczenie wartości zamówionych produktów dla każdego dostawcy.
SELECT d.nazwa AS dostawca, SUM(p.cena) AS laczna_wartosc
FROM dostawcy d
JOIN produkty_dostawcow pd ON d.id = pd.id_dostawcy
JOIN produkty p ON pd.id_produktu = p.id
JOIN elementy_zamowienia ez ON p.id = ez.id_produktu
JOIN zamowienia z ON ez.id_zamowienia = z.id
GROUP BY d.nazwa
HAVING SUM(p.cena) > 10000;

# Lista zamówień, które zostały anulowane zawiera również status dostawy i opis.
SELECT z.id, z.data_zamowienia, sd.`status`, sd.opis
FROM zamowienia z
JOIN status_dostaw sd ON z.id = sd.id_zamowienia
WHERE sd.`status` = 'Anulowane'
ORDER BY z.data_zamowienia;

# Wyświetlenie dostawców oraz produktów, które zostały przypisane do dostawców, 
#nazwiska klientów, którzy złożyli zamówienie na te produkty.
SELECT d.nazwa AS dostawca, p.nazwa AS produkt, k.nazwisko AS klient
FROM dostawcy d
JOIN produkty_dostawcow pd ON d.id = pd.id_dostawcy
JOIN produkty p ON pd.id_produktu = p.id
JOIN elementy_zamowienia ez ON p.id = ez.id_produktu
JOIN zamowienia z ON ez.id_zamowienia = z.id
JOIN klienci k ON z.id_klienta = k.id;

# Połączenie imienia i nazwiska pracowników w jedno pole. 
# Użycie funkcji `LEFT` w celu wyświetlenia tylko pierwszej litery imienia.
SELECT CONCAT(LEFT(p.imie, 1), '. ', p.nazwisko) AS pracownik
FROM pracownicy p;

# Lista klientów, którzy mają więcej niż jedno zamówienie, 
# oraz podsumowanie łącznej wartości tych zamówień.
SELECT k.nazwisko, k.imie, COUNT(z.id) AS liczba_zamowien, SUM(z.laczna_wartosc) AS laczna_wartosc
FROM klienci k
JOIN zamowienia z ON k.id = z.id_klienta
GROUP BY k.id
HAVING COUNT(z.id) > 1
ORDER BY laczna_wartosc DESC;

# Tworzenie tymczasowej tabeli WITH z danymi o średniej cenie produktów każdego dostawcy. 
# Wybór tylko tych dostawców, którzy mają średnią cenę powyżej 100 zł.
WITH SredniaCena AS (
SELECT d.nazwa AS dostawca, AVG(p.cena) AS srednia_cena
FROM dostawcy d
JOIN produkty_dostawcow pd ON d.id = pd.id_dostawcy
JOIN produkty p ON pd.id_produktu = p.id
GROUP BY d.nazwa
)
SELECT * FROM SredniaCena
WHERE srednia_cena > 100;

# Zapytanie pobiera dane o zamówieniach, w tym nazwisko klienta, nazwę produktu,
SELECT k.nazwisko AS nazwisko_klienta, p.nazwa AS nazwa_produktu,
SUBSTRING(p.opis, 1, 20) AS krotki_opis_produktu, 
SUM(z.laczna_wartosc) AS laczna_wartosc_zamowienia,
z.data_zamowienia
FROM zamowienia z
JOIN klienci k ON z.id_klienta = k.id
JOIN elementy_zamowienia ez ON z.id = ez.id_zamowienia
JOIN produkty p ON ez.id_produktu = p.id
GROUP BY z.id
ORDER BY z.data_zamowienia DESC
LIMIT 10;

# Zamówienia z wartością większą niż średnia wartość wszystkich zamówień
SELECT z.id AS id_zamowienia,
k.imie AS klient_imie,
k.nazwisko AS klient_nazwisko,
z.data_zamowienia,
z.laczna_wartosc
FROM zamowienia z
JOIN klienci k ON z.id_klienta = k.id
WHERE z.laczna_wartosc > (SELECT AVG(laczna_wartosc) FROM zamowienia);

#klienci, którzy wydali więcej niż 1000
SELECT k.id, k.imie, k.nazwisko, k.miasto, 
suma_zamowien.suma_wartosc
FROM (SELECT id_klienta, laczna_wartosc AS suma_wartosc 
FROM zamowienia 
GROUP BY id_klienta) AS suma_zamowien
JOIN klienci k ON suma_zamowien.id_klienta = k.id
WHERE suma_zamowien.suma_wartosc > 1000;

#Liczba produktów w zamówieniu i średnia cena produktu
SELECT z.id AS id_zamowienia,z.id_klienta,z.data_zamowienia,z.laczna_wartosc,
(SELECT COUNT(*) FROM elementy_zamowienia e WHERE e.id_zamowienia = z.id) AS liczba_produktow,
(SELECT AVG(p.cena) FROM produkty p JOIN elementy_zamowienia e ON e.id_produktu= p.id WHERE e.id_zamowienia= z.id) AS srednia_cena_produktu
FROM zamowienia z;