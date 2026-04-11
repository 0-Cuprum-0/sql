 /* Anastasiya, Kryvetskaya, 347865 czwartek 12.00

nazwa pliku z1_NumerAlbumy
*/

--CREATE DATABASE B6_BD
GO

--USE B6_BD
GO

/*
najpierw kasujemy dane
*/

IF OBJECT_ID(N'ETATY') IS NOT NULL -- jeśli obiekt istnieje
BEGIN
	DROP TABLE ETATY			-- to kasujemy
END

GO
IF OBJECT_ID(N'OSOBY') IS NOT NULL
BEGIN
	DROP TABLE OSOBY
END

GO
IF OBJECT_ID(N'FIRMY') IS NOT NULL
BEGIN
	DROP TABLE FIRMY
END

IF OBJECT_ID(N'MIASTA') IS NOT NULL
BEGIN
	DROP TABLE MIASTA
END

GO
IF OBJECT_ID(N'WOJ') IS NOT NULL
BEGIN
	DROP TABLE WOJ
END

GO

/*

CREATE TABLE dbo.NAZWA_TABELI (nazwa_kol typ NULL|NOT NULL [ew ograniczenia na kol] [,....])
CONTRAINT NAZWA_UNI RODZAJ ..

dbo - głowny uzytkownik serwera

*/
CREATE TABLE dbo.WOJ 
(	KOD_WOJ	nchar(3)		NOT NULL CONSTRAINT PK_WOJ PRIMARY KEY /* klucz głowny */
,	NAZWA	nvarchar(40)	NOT NULL
)
GO

CREATE TABLE dbo.MIASTA 
(	ID_MIASTA	int NOT NULL IDENTITY CONSTRAINT PK_MIASTA PRIMARY KEY
,	KOD_WOJ		nchar(3)		NOT NULL 
			CONSTRAINT FK_MIASTA__WOJ FOREIGN KEY /* klucz obcy, FK_MIASTA_WOJ to tylko nazwa dowolna */
			REFERENCES WOJ(KOD_WOJ)

,	NAZWA		nvarchar(40)	NOT NULL
)
GO

CREATE TABLE dbo.OSOBY 
(	ID_OSOBY	int NOT NULL IDENTITY CONSTRAINT PK_OSOBY PRIMARY KEY
,	ID_MIASTA	int	NOT NULL 
			CONSTRAINT FK_OSOBY__MIASTA FOREIGN KEY /* klucz obcy, FK_MIASTA_WOJ to tylko nazwa dowolna */
			REFERENCES MIASTA(ID_MIASTA)
,	imie	nvarchar(40) NOT NULL
,	NAZWISKO nvarchar(40)	NOT NULL
,	imie_i_nazwisko AS convert(nvarchar(23), LEFT(imie,1) + N'. ' + left(nazwisko,20))
)
GO

CREATE TABLE dbo.FIRMY 
(	NAZWA_SKR	nvarchar(10) NOT NULL CONSTRAINT PK_FIRMY PRIMARY KEY
,	ID_MIASTA	int	NOT NULL 
			CONSTRAINT FK_FIRMY__MIASTA FOREIGN KEY /* klucz obcy, FK_MIASTA_WOJ to tylko nazwa dowolna */
			REFERENCES MIASTA(ID_MIASTA)
,	nazwa	nvarchar(100) NOT NULL
,	kod_pocztowy nvarchar(10)	NOT NULL
,	ulica	nvarchar(100)	NOT NULL
)
GO

CREATE TABLE dbo.ETATY 
(	ID_OSOBY	int NOT NULL 
			CONSTRAINT FK_OSOBY_ETATY FOREIGN KEY 
			REFERENCES OSOBY(ID_OSOBY)
			
,	ID_FIRMY	nvarchar(10)	NOT NULL
			CONSTRAINT FK_ID_FIRMY FOREIGN KEY 
			REFERENCES FIRMY(NAZWA_SKR)
,	STANOWISKO	nvarchar(40) NOT NULL
,	PENSIA int NOT NULL
,	OD DATE NOT NULL
,	DO DATE NULL
,	ID_ETATU int NOT NULL IDENTITY CONSTRAINT ID_ET PRIMARY KEY


)
GO



	DECLARE @id_wwa int, @id_wes int, @id_gd int /* do miast */
	DECLARE @id_ms int, @id_jk1 int, @id_jk2 int, @kr_n int, @id_lub int, @id_ter int,  @id_szc int, @id_rzs int, @id_kra int,@id_wro int, @id_kie int, @id_pias int
	DECLARE  @id_kir int, @id_kan int , @id_paw int , @id_ann int, @id_ewa int, @id_ola int, @id_ad int, @id_pio int, @id_sasz int, @id_ole int, @id_ala int       /* do osób*/

	INSERT INTO WOJ (KOD_WOJ, NAZWA) VALUES 
			(N'MAZ', N'Mazowieckie')
		,	(N'POM', N'Pomorskie')
		,	(N'???', N'Nieznane')
		,	(N'LBI', N'Lubelskie')
		,	(N'LUB', N'Lubuskie')
		,	(N'SWI', N'Swiętokrzyskie')
		,	(N'MAL', N'Małopolskie')
		,	(N'WIE', N'Wielkopolskie')
		,	(N'LOD', N'Lódzkie')
		,	(N'OPO', N'Opolskie')


	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'MAZ', N'Wesoła')
	SET @id_wes = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'MAZ', N'Warszawa')
	SET @id_wwa = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'POM', N'Gdańsk')
	SET @id_gd = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'LBI', N'Lublin')
	SET @id_lub = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'LUB', N'Terespol')
	SET @id_ter = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'SWI', N'Szczecin')
	SET @id_szc = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'LBI', N'Rzeszów')
	SET @id_rzs = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'POM', N'Kraków')
	SET @id_kra = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'POM', N'Wrocław')
	SET @id_wro = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'POM', N'Kielce')
	SET @id_kie = SCOPE_IDENTITY() -- jakie ID dostaliśmy
	INSERT INTO MIASTA (KOD_WOJ, NAZWA) VALUES (N'MAZ', N'Piaseczno')
	SET @id_pias = SCOPE_IDENTITY() -- jakie ID dostaliśmy

	INSERT INTO FIRMY (NAZWA_SKR, nazwa, kod_pocztowy, ulica, ID_MIASTA) VALUES
			(N'PW', N'Politechnika Wska', N'36-94', N'Okropna', @id_wwa)
		,	(N'HP', N'Hewlett Packard', N'28-394', N'Miła', @id_wes)
	INSERT INTO FIRMY (NAZWA_SKR, nazwa, kod_pocztowy, ulica, ID_MIASTA) VALUES
			(N'FŁP', N'Fabruka łodzi podw', N'00-00', N'Fajna', @id_wwa),
			(N'SCH', N'Schtadler', N'00-02', N'Poważna', @id_wwa),
			(N'SAM', N'Samsung', N'00-05', N'Jasienna', @id_wes),
			(N'MWA', N'Metro Warszawskie', N'39-57', N'Puławska', @id_pias),
			(N'lUB', N'Lubaszka', N'93-26', N'lubielska', @id_szc)
	

	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Maciej', N'Stodolski', @id_wes)
	SET @id_ms = SCOPE_IDENTITY() -- maciej jakie ID

	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 	(N'Jacek', N'K', @id_wwa)
	SET @id_jk1 = SCOPE_IDENTITY()
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 	(N'król', N'Neptun', @id_wwa)
	SET @kr_n = SCOPE_IDENTITY()
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Kiril', N'Kucharew', @id_wes)
	SET @id_kir = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Karol', N'Nawrocki', @id_kra)
	SET @id_kan = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Paweł', N'Mosowski', @id_wro)
	SET @id_paw = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Anna', N'Jakubiak', @id_kie)
	SET @id_ann = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Ewa', N'Czerwona', @id_lub)
	SET @id_ewa = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Ola', N'Zielona', @id_kie)
	SET @id_ola = SCOPE_IDENTITY() --
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Adam', N'Czarny', @id_wro)
	SET @id_ad = SCOPE_IDENTITY() --
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Piotr', N'Orzeł', @id_ter)
	SET @id_pio = SCOPE_IDENTITY() --
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Sasza', N'Waza', @id_ter)
	SET @id_sasz = SCOPE_IDENTITY() --
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Olek', N'Kulik', @id_wes)
	SET @id_ole = SCOPE_IDENTITY() -- 
	INSERT INTO OSOBY (imie, nazwisko, ID_MIASTA) VALUES 
			(N'Ala', N'Kirimowa', @id_wwa)
	SET @id_ala = SCOPE_IDENTITY() -- 

	INSERT INTO ETATY(STANOWISKO, PENSIA, OD, DO, ID_OSOBY, ID_FIRMY) VALUES
 		(N'Dyrektor', 100000,'2002-10-13' ,'2003-10-13' ,  @kr_n, N'FŁP'),
		(N'Doradca', 10000,'2010-10-13' ,'2017-10-13' ,  @kr_n, N'FŁP'),
	/* aktywne */
		(N'Programista', 8000, '2020-01-01', NULL, @id_ms, N'PW'),
		(N'Analityk', 9000, '2021-05-01', NULL, @id_jk1, N'HP'),
		(N'Kierownik', 12000, '2019-03-01', NULL, @id_kir, N'SAM'),
		(N'Inżynier', 8500, '2022-06-01', NULL, @id_kan, N'SCH'),
		(N'Tester', 6000, '2021-07-01', NULL, @id_paw, N'MWA'),
		(N'Specjalista', 7000, '2023-01-01', NULL, @id_ann, N'PW'),
		(N'Administrator', 7500, '2022-02-01', NULL, @id_ola, N'HP'),
		(N'DevOps', 11000, '2021-09-01', NULL, @id_ad, N'SAM'),
/* archiwalne */
		(N'Praktykant', 3000, '2018-01-01', '2019-01-01', @id_pio, N'PW'),
		(N'Asystent', 4000, '2017-01-01', '2018-01-01', @id_pio, N'HP'),

		(N'Sprzedawca', 3500, '2016-01-01', '2017-01-01', @id_sasz, N'SCH'),
		(N'Magazynier', 3200, '2015-01-01', '2016-01-01', @id_sasz, N'MWA'),

/*ta sama osoba wiele etatów*/
		(N'Programista', 8500, '2020-01-01', '2021-01-01', @id_ms, N'HP'),
		(N'Programista', 9000, '2021-02-01', NULL, @id_ms, N'SCH'),

		(N'Konsultant', 6500, '2019-01-01', '2020-01-01', @id_kir, N'PW'),
		(N'Konsultant', 7000, '2020-02-01', NULL, @id_kir, N'HP');




/* mając te wszystkie id osób możecie wstawić etaty */
/* wyjasnienia do cw 1

Jak proszę 12  osób w 3 mieastach to miast moze byc wiecej ale nikt tam nie mieszka
Jak proszę 15 etatow ale tylko dla 9 osób (z ttych 12) tzn ze 4 osoby nigdy nie pracowaly

to o co proszę to minimalna liczba wierszy w tabeli
*/

select miasta.* from miasta
/*
KOD_WOJ NAZWA
------- -----------------------
???     Nieznane
LBI     Lubelskie
LOD     Łódzkie
LUB     Lubuskie
MAL     Małopolskie
MAZ     Mazowieckie
OPO     Opolskie
POM     Pomorskie
SWI     Świętokrzyskie
WIE     Wielkopolskie
*/
select etaty.* from etaty
/*
ID_OSOBY ID_FIRMY STANOWISKO    PENSJA  OD          DO          ID_ETATU
-------- -------- ------------- ------- ---------- ---------- ----------
3        FŁP      Dyrektor      100000  2002-10-13 2003-10-13  1
3        FŁP      Doradca       10000   2010-10-13 2017-10-13  2
1        PW       Programista   8000    2020-01-01 NULL        3
2        HP       Analityk      9000    2021-05-01 NULL        4
4        SAM      Kierownik     12000   2019-03-01 NULL        5
5        SCH      Inżynier      8500    2022-06-01 NULL        6
6        MWA      Tester        6000    2021-07-01 NULL        7
7        PW       Specjalista   7000    2023-01-01 NULL        8
9        HP       Administrator 7500    2022-02-01 NULL        9
10       SAM      DevOps        11000   2021-09-01 NULL        10
11       PW       Praktykant    3000    2018-01-01 2019-01-01  11
11       HP       Asystent      4000    2017-01-01 2018-01-01  12
12       SCH      Sprzedawca    3500    2016-01-01 2017-01-01  13
12       MWA      Magazynier    3200    2015-01-01 2016-01-01  14
1        HP       Programista   8500    2020-01-01 2021-01-01  15
1        SCH      Programista   9000    2021-02-01 NULL        16
4        PW       Konsultant    6500    2019-01-01 2020-01-01  17
4        HP       Konsultant    7000    2020-02-01 NULL        18

*/
select osoby.* from osoby
/*
ID_OSOBY ID_MIASTA IMIE     NAZWISKO   IMIE_I_NAZWISKO
--------- -------- -------- ----------- ----------------
1         1        Maciej   Stodolski  M. Stodolski
2         2        Jacek    K          J. K
3         2        król     Neptun     k. Neptun
4         1        Kiril    Kucharew   K. Kucharew
5         8        Karol    Nawrocki   K. Nawrocki
6         9        Paweł    Mosowski   P. Mosowski
7         10       Anna     Jakubiak   A. Jakubiak
8         4        Ewa      Czerwona   E. Czerwona
9         10       Ola      Zielona    O. Zielona
10        9        Adam     Czarny     A. Czarny
11        5        Piotr    Orzeł      P. Orzeł
12        5        Sasza    Waza       S. Waza
13        1        Olek     Kulik      O. Kulik
14        2        Ala      Kirimowa   A. Kirimowa
*/
select woj.* from woj
/*
KOD_WOJ  NAZWA
-------  ----------------
???      Nieznane
LBI      Lubelskie
LOD      Lódzkie
LUB      Lubuskie
MAL      Małopolskie
MAZ      Mazowieckie
OPO      Opolskie
POM      Pomorskie
SWI      Świętokrzyskie
WIE      Wielkopolskie
*/




select f.* from firmy f
/* 
NAZWA_SKR  ID_MIASTA  nazwa                   kod_pocztowy  ulica
----------  ---------  --------------------   ------------  ----------------
FŁP        2          Fabruka łodzi podw      00-00         Fajna
HP         1          Hewlett Packard         28-394        Miła
lUB        6          Lubaszka                93-26         lubielska
MWA        11         Metro Warszawskie       39-57         Puławska
PW         2          Politechnika Wska       36-94         Okropna
SAM        1          Samsung                 00-05         Jasienna
SCH        2          Schtadler               00-02         Poważna
*/



/*
Z4 =DODATKOWE PRZECZWICENIE=================================================================================================================

11.4.26

*/

/*
FIRMA GDZIE NIE MA ETATÓW
*/

SELECT f.NAZWA_SKR
FROM firmy f
LEFT JOIN ETATY e ON (e.ID_FIRMY = f.NAZWA_SKR)
WHERE e.ID_ETATU is NULL

SELECT * from FIRMY

/*
LICZBA AKTUALNYCH ETATÓW DLA KAŻDEJ FIRMY
*/

SELECT f.nazwa AS [nazwa firmy], l.*
FROM firmy f 
LEFT JOIN (
	SELECT COUNT(*) AS liczba_etatów, e.ID_FIRMY
	FROM etaty e
	WHERE DO is null
	GROUP BY e.ID_FIRMY
) l ON (l.ID_FIRMY = f.NAZWA_SKR)

--LEFT JOIN zostawia NULL te które nie mają i pokazuje wszysce  
/*
nazwa firmy                                                                                          liczba_etatów ID_FIRMY
---------------------------------------------------------------------------------------------------- ------------- ----------
Fabruka łodzi podw                                                                                   NULL          NULL
Hewlett Packard                                                                                      3             HP
Lubaszka                                                                                             NULL          NULL
Metro Warszawskie                                                                                    1             MWA
Politechnika Wska                                                                                    2             PW
Samsung                                                                                              2             SAM
Schtadler                                                                                            2             SCH

(7 rows affected)

*/

SELECT f.nazwa AS [nazwa firmy], l.*
FROM firmy f 
JOIN (
	SELECT COUNT(*) AS liczba_etatów, e.ID_FIRMY
	FROM etaty e
	WHERE DO is null
	GROUP BY e.ID_FIRMY
) l ON (l.ID_FIRMY = f.NAZWA_SKR)

/*
nazwa firmy                                                                                          liczba_etatów ID_FIRMY
---------------------------------------------------------------------------------------------------- ------------- ----------
Hewlett Packard                                                                                      3             HP
Metro Warszawskie                                                                                    1             MWA
Politechnika Wska                                                                                    2             PW
Samsung                                                                                              2             SAM
Schtadler                                                                                            2             SCH

(5 rows affected)
*/

/*
lista osób, ID_OSOBY, suma_akt_zarobkow z akt etatów
*/


SELECT o.imie_i_nazwisko, x.suma_mies_zar, o.id_osoby
	FROM osoby o
	LEFT JOIN ( SELECT SUM(ew.PENSIA) AS suma_mies_zar, ew.id_osoby 
			FROM etaty ew
			WHERE ew.do is null -- tylko z aktualnych
			GROUP BY ew.id_osoby
		) x ON (x.id_osoby = o.id_osoby)



		/*
		imie_i_nazwisko         suma_mies_zar id_osoby
----------------------- ------------- -----------
M. Stodolski            17000         1
J. K                    9000          2
k. Neptun               NULL          3
K. Kucharew             19000         4
K. Nawrocki             8500          5
P. Mosowski             6000          6
A. Jakubiak             7000          7
E. Czerwona             NULL          8
O. Zielona              7500          9
A. Czarny               11000         10
P. Orzeł                NULL          11
S. Waza                 NULL          12
O. Kulik                NULL          13
A. Kirimowa             NULL          14

(14 rows affected)


		*/

		SELECT o.imie_i_nazwisko, x.suma_mies_zar, o.id_osoby
	FROM osoby o
	JOIN ( SELECT SUM(ew.pensia) AS suma_mies_zar, ew.id_osoby 
			FROM etaty ew
			WHERE ew.do is null -- tylko z aktualnych
			GROUP BY ew.id_osoby
		) x ON (x.id_osoby = o.id_osoby)
UNION ALL -- ALL opcja ale jak wiemy ze mozna to MUSIMY
SELECT o.imie_i_nazwisko,  NULL, o.id_osoby
	FROM osoby o
	WHERE NOT EXISTS (SELECT 1 FROM etaty ew WHERE ew.id_osoby = o.id_osoby AND ew.do is null)
	ORDER BY 2
select COUNT(*) from osoby 

/*

imie_i_nazwisko         suma_mies_zar id_osoby
----------------------- ------------- -----------
k. Neptun               NULL          3
E. Czerwona             NULL          8
P. Orzeł                NULL          11
S. Waza                 NULL          12
O. Kulik                NULL          13
A. Kirimowa             NULL          14
P. Mosowski             6000          6
A. Jakubiak             7000          7
O. Zielona              7500          9
K. Nawrocki             8500          5
J. K                    9000          2
A. Czarny               11000         10
M. Stodolski            17000         1
K. Kucharew             19000         4

(14 rows affected)
*/







