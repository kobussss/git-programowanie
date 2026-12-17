USE infs_kaczanw;
SHOW TABLES;
SELECT
	employee_id,
    nazwisko,
    pensja,
    RANK() OVER (ORDER BY pensja DESC) AS ranking_pensji FROM employees;

SELECT
	employee_id,
    nazwisko,
    pensja,
    SUM(pensja) OVER () AS calkowita_suma_pensji FROM employees;

SELECT
	e.nazwisko,
    p.nazwa AS nazwa_produktu,
    SUM(pozycja_zamowienia.cena * pozycja.zamowienia.ilosc) OVER (PARTITION BY e.employee_id) AS skumulowana_wartosc_sprzedazy,
    RANK() OVER (ORDER BY (pozycja_zamowienia.cena * pozycja_zamowienia.ilosc) DESC) AS ranking_wartosci_sprzedazy
FROM pozycja_zamowienia
JOIN zamowienia ON pozycja_zamowienia.id_zamowienia = zamowienia.id_zamowienia
JOIN pracownicy ON zamowienia.id_pracownika = pracownicy.id_pracownika
JOIN produkty ON pozycja_zamowienia.id_produktu = produkty.id_produktu;