use infs_kaczanw;
#CREATE TABLE pracownicy (
#    id INT AUTO_INCREMENT PRIMARY KEY,
#    imie VARCHAR(50) NOT NULL,
#    nazwisko VARCHAR(80) NOT NULL,
#    numer_telefonu VARCHAR(20),
#    wizytowka VARCHAR(255)
#);


#SELECT 
#	imie,
#	nazwisko,
#	nr_telefonu, 
#	CONCAT(imie, " ", nazwisko, " ", nr_telefonu) AS wizytowka
#FROM PRACOWNICY;


CREATE TABLE klienci (
id_klienta INT auto_increment PRIMARY KEY,
imie VARCHAR(50) NOT NULL,
nazwisko VARCHAR (50) NOT NULL,
email VARCHAR (100),
miasto VARCHAR (50)
);

CREATE TABLE zamowienia (
id_zamowienia INT AUTO_INCREMENT PRIMARY KEY,
id_klienta INT NOT NULL,
data_zamowienia DATE,
kwota DECIMAL(10,2),
FOREIGN KEY (id_klienta) REFERENCES klienci(id_klienta)
);

INSERT INTO klienci (imie, nazwisko, email, miasto) VALUES
('Jan', 'Kowalski', 'meknife@elo.pl', 'Legnica'),
('Mariusz', 'Bielec', 'mariusz.trawka@lw.com', 'Zabrze'),
('Jan Maciej', 'Suchomski', 'gsz.a4@parura.com', 'Gurowo'),
('Krystian', 'Roman', NULL, 'Bartoszyce'),
('Jakub', 'Muha', 'rs81.03g@sila.pl', 'Klebowo');

INSERT INTO zamowienia (id_klienta, data_zamowienia, kwota) VALUES
(2, '2026-01-12', 420.00),
(3, '2026-10-11', 1049.00),
(4, '2025-14-05', 30.00),
(2, '2026-02-12', 300.00);

SELECT * FROM klienci;
SELECT * FROM zamowienia;

SELECT klienci.*
FROM klienci
LEFT JOIN zamowienia
ON klienci.id_klienta = zamowienia.id_klienta
WHERE zamowienia.id_klienta IS NULL;

#SELECT *
#FROM klienci
#WHERE id_klienta NOT IN (
#	SELECT id_klienta
#    FROM zamowienia
#);


CREATE TABLE UNIT (
UNIT_ID INT AUTO_INCREMENT PRIMARY KEY,
UNIT_NAME VARCHAR(50) NOT NULL
);

CREATE TABLE INVENTORY (
INVENTORY_ID INT AUTO_INCREMENT PRIMARY KEY,
PRODUCT_NAME VARCHAR(100),
UNIT_ID INT,
FOREIGN KEY (UNIT_ID) REFERENCES UNIT(UNIT_ID)
);

INSERT INTO UNIT (UNIT_NAME) VALUES
('sztuka'),
('kilogram'),
('litr'),
('metr'),
('opakowanie'),
('tona');

INSERT INTO INVENTORY (PRODUCT_NAME, UNIT_ID) VALUES
('woda', 3),
('przyprawy', 2),
('jajka', 1),
('folia', 4);

SELECT UNIT.UNIT_NAME
FROM INVENTORY
RIGHT JOIN UNIT
ON INVENTORY.UNIT_ID = UNIT.UNIT_ID
WHERE INVENTORY.UNIT_ID IS NULL;




