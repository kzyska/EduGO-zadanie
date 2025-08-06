--=============================-- 
-- Zadanie zostało wykonane w SQL oraz w Pythonie
-- Całość znajduje się w repozytorium GIT
-- 
-- LINK do repo: https://github.com/kzyska/EduGO-zadanie.git
-- ============================--


-- Przygotowanie bazy danych

-- Stworzenie tabeli "katalog_produktow"
CREATE TABLE katalog_produktow (
	ID_Produktu_Katalog INT PRIMARY KEY,
	Nazwa_Produktu VARCHAR(255),
	Cena_Katalogowa DECIMAL(10, 2),
	Kategoria_Produktu VARCHAR(255)
);

-- Stworzenie tabeli "raport_kwartalny_sprzedaz"
CREATE TABLE raport_kwartalny_sprzedaz (
	Data_Transakcji VARCHAR(255),
	ID_Produktu_Sprzedaz INT,
	Region VARCHAR(255),
	Ilosc_Sprzedana INT,
	Cena_Jednostkowa_Transakcji DECIMAL (10,2),
	Wartosc_Sprzedazy DECIMAL (10,2)
);

_______________________________________________________

-- Zadanie 1
SELECT 
	COUNT (DISTINCT public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz) AS transakcje_bez_odpowiednika
FROM
	public.katalog_produktow
RIGHT JOIN
	public.raport_kwartalny_sprzedaz
ON
	public.katalog_produktow.ID_Produktu_Katalog=public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz
WHERE
    public.katalog_produktow.ID_Produktu_Katalog IS NULL;



-- Zadanie 2
SELECT 
	SUM(Wartosc_Sprzedazy) AS calkowita_wartosc_sprzedazy
FROM
	public.katalog_produktow
JOIN
	public.raport_kwartalny_sprzedaz
ON
	public.katalog_produktow.ID_Produktu_Katalog=public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz;



-- Zadanie 3
SELECT 
	public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz,
	public.katalog_produktow.Nazwa_Produktu,
	public.katalog_produktow.Cena_Katalogowa,
	ROUND (AVG(Cena_Jednostkowa_Transakcji), 2) AS srednia_cena,
	ROUND(((AVG(Cena_Jednostkowa_Transakcji) - Cena_Katalogowa)/Cena_Katalogowa)* 100, 2) AS srednia_roznica_procentowa,
	ROUND(ABS((AVG(Cena_Jednostkowa_Transakcji) - Cena_Katalogowa)/Cena_Katalogowa)* 100, 2) AS srednia_roznica_procentowa_abs
FROM
	public.katalog_produktow
JOIN
	public.raport_kwartalny_sprzedaz
ON
	public.katalog_produktow.ID_Produktu_Katalog=public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz
WHERE 
	public.katalog_produktow.ID_Produktu_Katalog IS NOT NULL
GROUP BY
	public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz,
	public.katalog_produktow.Cena_Katalogowa,
	public.katalog_produktow.Nazwa_Produktu
ORDER BY 
	srednia_roznica_procentowa_abs DESC
LIMIT 1;



-- Zadanie 4
SELECT 
	COUNT (*) AS liczba_niepasujacych_rekordow
FROM (
	SELECT 
		public.raport_kwartalny_sprzedaz.ID_Produktu_Sprzedaz,
		public.raport_kwartalny_sprzedaz.Ilosc_Sprzedana,
		public.raport_kwartalny_sprzedaz.Cena_Jednostkowa_Transakcji,
		public.raport_kwartalny_sprzedaz.Wartosc_Sprzedazy,
		Ilosc_Sprzedana * Cena_Jednostkowa_Transakcji AS Iloczyn_Ilość_Cena,
		Ilosc_Sprzedana * Cena_Jednostkowa_Transakcji - Wartosc_Sprzedazy AS roznica
	FROM
		public.raport_kwartalny_sprzedaz
	WHERE 
		public.raport_kwartalny_sprzedaz.Wartosc_Sprzedazy != Ilosc_Sprzedana * Cena_Jednostkowa_Transakcji
)
	