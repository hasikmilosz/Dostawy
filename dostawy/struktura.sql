CREATE DATABASE dostawy;

USE dostawy;
	
CREATE TABLE `firmy` (
	`id` INT(11) UNIQUE NOT NULL AUTO_INCREMENT,
	`nazwa` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`miasto` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`ulica` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`nr_budynku` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`email` VARCHAR(40) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`telefon` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

RENAME TABLE firmy TO dostawcy;

CREATE TABLE `klienci` (
	`id` INT(11) UNIQUE NOT NULL AUTO_INCREMENT,
	`imie` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`nazwisko` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`miasto` VARCHAR(20) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`ulica` VARCHAR(20) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`nr_domu` VARCHAR(20) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`email` VARCHAR(40) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`telefon` VARCHAR(20) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`czy_pierwsze_zamowienie` TINYINT(1) NOT NULL DEFAULT 0,
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

INSERT INTO klienci (id, imie, nazwisko, miasto, ulica, nr_domu, email, telefon) 
VALUES (1, 'Anonimowy', 'Klient', '-', '-', '-', '-', '-');

CREATE TABLE `pracownicy` (
	`id` INT(11) UNIQUE NOT NULL AUTO_INCREMENT,
	`imie` VARCHAR(30) NOT NULL DEFAULT '0' COLLATE 'utf8mb4_uca1400_ai_ci',
	`nazwisko` VARCHAR(30) NOT NULL DEFAULT '0' COLLATE 'utf8mb4_uca1400_ai_ci',
	`email` VARCHAR(40) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`telefon` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`miasto` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`ulica` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`nr_budynku` VARCHAR(30) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

CREATE TABLE `produkty` (
	`id` INT(11) UNIQUE NOT NULL AUTO_INCREMENT,
	`nazwa` VARCHAR(30) NOT NULL DEFAULT '0' COLLATE 'utf8mb4_uca1400_ai_ci',
	`opis` VARCHAR(100) NOT NULL DEFAULT '0' COLLATE 'utf8mb4_uca1400_ai_ci',
	`cena` DECIMAL(10,2) NOT NULL DEFAULT '0.00',
	`ilosc` INT(11) NOT NULL DEFAULT '0',
	PRIMARY KEY (`id`) USING BTREE,
	CONSTRAINT `cena` CHECK (`cena` > 0),
	CONSTRAINT `ilosc` CHECK (`ilosc` >= 0)
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

#INSERT INTO `produkty` VALUES (NULL,"cos","cos",-32,13);
#INSERT INTO `produkty` VALUES (NULL,"cos","cos",34,0);

CREATE TABLE `zamowienia` (
	`id` INT(11) NOT NULL AUTO_INCREMENT,
	`id_klienta` INT(11) NOT NULL DEFAULT '0',
	`data_zamowienia` DATE NOT NULL,
	`laczna_wartosc` FLOAT(11,2) NULL DEFAULT NULL,
	`czy_pierwsze_zamowienie` TINYINT(1) NULL DEFAULT NULL,
	PRIMARY KEY (`id`) USING BTREE,
	UNIQUE INDEX `id` (`id`) USING BTREE,
	INDEX `FK__klienci` (`id_klienta`) USING BTREE,
	CONSTRAINT `FK__klienci` FOREIGN KEY (`id_klienta`) REFERENCES `klienci` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;


CREATE TABLE `elementy_zamowienia` (
	`id_zamowienia` INT(11) NULL DEFAULT NULL,
	`id_produktu` INT(11) NULL DEFAULT NULL,
	INDEX `FK__zamowienia` (`id_zamowienia`) USING BTREE,
	INDEX `FK__produkty` (`id_produktu`) USING BTREE,
	CONSTRAINT `FK__produkty` FOREIGN KEY (`id_produktu`) REFERENCES `produkty` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT,
	CONSTRAINT `FK__zamowienia` FOREIGN KEY (`id_zamowienia`) REFERENCES `zamowienia` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

CREATE TABLE `pracownicy_dostawcow` (
	`id_dostawcy` INT(11) NULL DEFAULT NULL,
	`id_pracownika` INT(11) NULL DEFAULT NULL,
	INDEX `FK__dostawcy` (`id_dostawcy`) USING BTREE,
	INDEX `FK_pracownicy_dostawcow_pracownicy` (`id_pracownika`) USING BTREE,
	CONSTRAINT `FK__dostawcy` FOREIGN KEY (`id_dostawcy`) REFERENCES `dostawcy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT,
	CONSTRAINT `FK_pracownicy_dostawcow_pracownicy` FOREIGN KEY (`id_pracownika`) REFERENCES `pracownicy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

TRUNCATE TABLE	pracownicy_dostawcow; 

DROP TABLE IF EXISTS pracownicy_dostawcow;


CREATE TABLE `pracownicy_dostawcow` (
	`id_dostawcy` INT(11) NULL DEFAULT NULL,
	`id_pracownika` INT(11) NULL DEFAULT NULL,
	INDEX `FK__dostawcy` (`id_dostawcy`) USING BTREE,
	INDEX `FK_pracownicy_dostawcow_pracownicy` (`id_pracownika`) USING BTREE,
	CONSTRAINT `FK__dostawcy` FOREIGN KEY (`id_dostawcy`) REFERENCES `dostawcy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT,
	CONSTRAINT `FK_pracownicy_dostawcow_pracownicy` FOREIGN KEY (`id_pracownika`) REFERENCES `pracownicy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;
CREATE TABLE `produkty_dostawcow` (
	`id_dostawcy` INT(11) NULL DEFAULT NULL,
	`id_produktu` INT(11) NULL DEFAULT NULL,
	INDEX `FK_produkty_dostawcow_produkty` (`id_produktu`) USING BTREE,
	INDEX `FK_produkty_dostawcow_dostawcy` (`id_dostawcy`) USING BTREE,
	CONSTRAINT `FK_produkty_dostawcow_dostawcy` FOREIGN KEY (`id_dostawcy`) REFERENCES `pracownicy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT,
	CONSTRAINT `FK_produkty_dostawcow_produkty` FOREIGN KEY (`id_produktu`) REFERENCES `produkty` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;

CREATE TABLE `status_dostaw` (
	`id_zamowienia` INT(11) UNIQUE NOT NULL AUTO_INCREMENT,
	`status` ENUM('Dostarczone','Przygotowywane','W drodze','Anulowane') NULL DEFAULT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`opis` VARCHAR(100) NULL DEFAULT '' COLLATE 'utf8mb4_uca1400_ai_ci',
	`data_dostarczenia` DATE NULL DEFAULT NULL,
	PRIMARY KEY (`id_zamowienia`) USING BTREE,
	INDEX `FK_status_dostaw_zamowienia` (`id_zamowienia`) USING BTREE,
	CONSTRAINT `FK_status_dostaw_zamowienia` FOREIGN KEY (`id_zamowienia`) REFERENCES `zamowienia` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT
)
COLLATE='utf8mb4_uca1400_ai_ci'
ENGINE=InnoDB
;


ALTER TABLE `produkty`
	CHANGE COLUMN `cena` `cena` DECIMAL(10,2) NOT NULL DEFAULT 0 AFTER `opis`;

ALTER TABLE `produkty_dostawcow`
	DROP FOREIGN KEY `FK_produkty_dostawcow_dostawcy`;
ALTER TABLE `produkty_dostawcow`
	ADD CONSTRAINT `FK_produkty_dostawcow_dostawcy` FOREIGN KEY (`id_dostawcy`) REFERENCES `dostawcy` (`id`) ON UPDATE CASCADE ON DELETE RESTRICT;
	
ALTER TABLE `pracownicy`
	DROP COLUMN `miasto`,
	DROP COLUMN `ulica`,
	DROP COLUMN `nr_budynku`;

ALTER TABLE `klienci`
	DROP COLUMN `czy_pierwsze_zamowienie`;
	
DELIMITER $$

# Zapewnia, że cena produktu nie może być <= 0, a ilość nie może być < 0
CREATE TRIGGER before_insert_produkty
BEFORE INSERT ON produkty
FOR EACH ROW
BEGIN
    IF NEW.cena <= 0 THEN
        SET NEW.cena = 1.00;
    END IF;
    
    IF NEW.ilosc < 0 THEN
        SET NEW.ilosc = 0;
    END IF;
END $$

#INSERT INTO `produkty` VALUES (NULL,"cos","cos",-32,13);
#INSERT INTO `produkty` VALUES (NULL,"cos","cos",34,-32);

# Przypisuje zamówienia usuwanego klienta do domyślnego klienta (id = 1)
CREATE TRIGGER before_delete_klienci
BEFORE DELETE ON klienci
FOR EACH ROW
BEGIN
    UPDATE zamowienia 
    SET id_klienta = 1  
    WHERE id_klienta = OLD.id;
END $$
#DELETE FROM klienci WHERE id = 2723;

# Automatycznie ustawia status zamówienia na "Przygotowywane" jeśli nie podano statusu
CREATE TRIGGER before_insert_status_dostaw
BEFORE INSERT ON status_dostaw
FOR EACH ROW
BEGIN
    IF NEW.status IS NULL THEN
        SET NEW.status = 'Przygotowywane';
    END IF;
END $$

#INSERT INTO klienci(klienci.id,klienci.imie,nazwisko,miasto,ulica, nr_domu, klienci.email, telefon) VALUES(6000,"cos","cos","Poznań","któraś","32A","cos@gmail","354235235325");
#INSERT INTO zamowienia(zamowienia.id,zamowienia.id_klienta,zamowienia.data_zamowienia,laczna_wartosc,zamowienia.czy_pierwsze_zamowienie) VALUES(6000,6000,"2025-01-21",NULL,1);
#INSERT INTO status_dostaw(id_zamowienia,`status`,opis,data_dostarczenia) VALUES(6000, NULL,"cos",'2024-11-25');

# Po dodaniu produktu do zamówienia, zmniejsza jego ilość
CREATE TRIGGER after_insert_elementy_zamowienia_update_ilosc
AFTER INSERT ON elementy_zamowienia
FOR EACH ROW
BEGIN
    UPDATE produkty
    SET ilosc = GREATEST(0, ilosc - 1)
    WHERE id = NEW.id_produktu;
END $$

#INSERT INTO zamowienia(zamowienia.id,zamowienia.id_klienta,zamowienia.data_zamowienia,laczna_wartosc,zamowienia.czy_pierwsze_zamowienie) VALUES(7000,6000,"2025-01-21",NULL,1);
#INSERT INTO `produkty` VALUES (6000,"cos","cos",30,13);
#INSERT INTO elementy_zamowienia(elementy_zamowienia.id_zamowienia,elementy_zamowienia.id_produktu) VALUES(7000,6000);

# Uniemożliwia tworzenie zamówień z datą w przeszłości
CREATE TRIGGER before_insert_zamowienia_data
BEFORE INSERT ON zamowienia
FOR EACH ROW
BEGIN
    IF NEW.data_zamowienia < CURDATE() THEN
        SET NEW.data_zamowienia = CURDATE();
    END IF;
END $$

#INSERT INTO zamowienia(zamowienia.id,zamowienia.id_klienta,zamowienia.data_zamowienia,laczna_wartosc,zamowienia.czy_pierwsze_zamowienie) VALUES(8000,6000,"2025-01-21",NULL,1);

# Jeśli laczna_wartosc zamówienia wynosi NULL, ustawia 0.00
CREATE TRIGGER before_insert_zamowienia
BEFORE INSERT ON zamowienia
FOR EACH ROW
BEGIN
    IF NEW.laczna_wartosc IS NULL THEN
        SET NEW.laczna_wartosc = 0.00;
    END IF;
END $$

DELIMITER ;

#INSERT INTO zamowienia(zamowienia.id,zamowienia.id_klienta,zamowienia.data_zamowienia,laczna_wartosc,zamowienia.czy_pierwsze_zamowienie) VALUES(9000,6000,"2025-01-21",NULL,1);

#stworzenie funckji która oblicza wartość zamówienia
DELIMITER $$

CREATE FUNCTION oblicz_wartosc_zamowienia(id_ INT)
RETURNS DECIMAL(10,2)
BEGIN
    DECLARE wartosc DECIMAL(10,2) DEFAULT 0;

    # Suma cen produktów
    SELECT SUM(p.cena)
    INTO wartosc
    FROM produkty p
    JOIN elementy_zamowienia e ON p.id = e.id_produktu
    WHERE e.id_zamowienia = id_;

    RETURN wartosc;
END $$
DELIMITER ;
#stworzenie trigger, który wpisuje wartość zamówienia
DELIMITER $$

CREATE TRIGGER po_dodaniu_zamowienia
AFTER INSERT ON elementy_zamowienia
FOR EACH ROW
BEGIN
    UPDATE zamowienia SET laczna_wartosc = oblicz_wartosc_zamowienia(NEW.id_zamowienia)
	 WHERE id = NEW.id_zamowienia;
END $$

DELIMITER ;

#Widok 1: Zamówienia z danymi klientów
CREATE VIEW widok_zamowienia_klienci AS
SELECT z.id AS id_zamowienia,
k.imie,
k.nazwisko,
k.miasto,
k.email,
z.data_zamowienia,
z.laczna_wartosc
FROM zamowienia z
JOIN klienci k ON z.id_klienta = k.id;

#Widok 2: Produkty z danymi dostawców
CREATE VIEW widok_produkty_dostawcy AS
SELECT p.id AS id_produktu,
p.nazwa AS nazwa_produktu,
p.cena,
d.nazwa AS nazwa_dostawcy,
d.miasto AS miasto_dostawcy
FROM produkty p
JOIN produkty_dostawcow pd ON p.id = pd.id_produktu
JOIN dostawcy d ON pd.id_dostawcy = d.id;
SELECT * FROM widok_zamowienia_klienci;
SELECT * FROM widok_produkty_dostawcy;


# Tworzenie użytkowników
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'admin123';
CREATE USER 'pracownik'@'localhost' IDENTIFIED BY 'pracownik123';
CREATE USER 'pracownik_nowy'@'localhost' IDENTIFIED BY 'pracownikn123';
CREATE USER 'klient'@'localhost' IDENTIFIED BY 'klient123';
CREATE USER 'inny'@'localhost' IDENTIFIED BY 'inny123';

# ADMIN (pełne uprawnienia do bazy)
GRANT ALL PRIVILEGES ON dostawy.* TO 'admin'@'localhost';

# PRACOWNIK(może modyfikować produkty, zamówienia, widzieć widoki)
GRANT SELECT, INSERT, UPDATE, DELETE ON dostawy.produkty TO 'pracownik'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON dostawy.zamowienia TO 'pracownik'@'localhost';
GRANT SELECT ON dostawy.widok_zamowienia_klienci TO 'pracownik'@'localhost';
GRANT SELECT ON dostawy.widok_produkty_dostawcy TO 'pracownik'@'localhost';

# PRACOWNIK NOWY (może tylko przeglądać dane, bez edycji)
GRANT SELECT ON dostawy.produkty TO 'pracownik_nowy'@'localhost';
GRANT SELECT ON dostawy.zamowienia TO 'pracownik_nowy'@'localhost';
GRANT SELECT ON dostawy.widok_zamowienia_klienci TO 'pracownik_nowy'@'localhost';

# KLIENT (może zobaczyć swoje zamówienia, ale nie edytować ich)
GRANT SELECT ON dostawy.widok_zamowienia_klienci TO 'klient'@'localhost';

# INNY (tylko dostęp do widoku produktów, bez cen)
GRANT SELECT (id_produktu, nazwa_produktu) ON dostawy.widok_produkty_dostawcy TO 'inny'@'localhost';

REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'pracownik_nowy'@'localhost';
DROP USER 'pracownik_nowy'@'localhost';
#DROP USER 'admin'@'localhost';
#DROP USER 'pracownik'@'localhost';
#DROP USER 'klient'@'localhost';
#DROP USER 'inny'@'localhost';
