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

/*==================================================================================
delete from miasta where nazwa = N'Piaseczno'

Msg 547, Level 16, State 0, Line 266
The DELETE statement conflicted with the REFERENCE constraint "FK_FIRMY__MIASTA". The conflict occurred in database "b6_347865", table "dbo.FIRMY", column 'ID_MIASTA'.
The statement has been terminated.

delete from miasta where nazwa = N'Piaseczno'*/


/*===================================================================================
insert into osoby(imie, nazwisko, id_miasta) values (N'Test', N'Test', 789)

(7 rows affected)
Msg 547, Level 16, State 0, Line 343
The INSERT statement conflicted with the FOREIGN KEY constraint "FK_OSOBY__MIASTA". The conflict occurred in database "b6_347865", table "dbo.MIASTA", column 'ID_MIASTA'.
The statement has been terminated.
*/

/*===================================================================================
insert into etaty(imie, nazwisko, id_miasta) values (N'Test', N'Test', 789)

(7 rows affected)
Msg 547, Level 16, State 0, Line 343
The INSERT statement conflicted with the FOREIGN KEY constraint "FK_OSOBY__MIASTA". The conflict occurred in database "b6_347865", table "dbo.MIASTA", column 'ID_MIASTA'.
The statement has been terminated.
*/


/*===================================================================================
	INSERT INTO ETATY(STANOWISKO, PENSIA,OD, DO, ID_OSOBY, ID_FIRMY) VALUES
 		(N'Test', 1004000,'2022-10-10', NULL,  999, N'FŁP')

(7 rows affected)
Msg 547, Level 16, State 0, Line 362
The INSERT statement conflicted with the FOREIGN KEY constraint "FK_OSOBY_ETATY". The conflict occurred in database "b6_347865", table "dbo.OSOBY", column 'ID_OSOBY'.
The statement has been terminated.

*/





/*
Z2 ==================================================================================================================
*/

/* wyk BD 2026.03.17
jak profil nie przechodzi automatycznie 
do wybranej bazy po zalogowaniu to tak przechodzimy
*/
-- use pwx_db -- przejdz do bazy PWX_DB
go

/*
praca z SQL to nawiązanie połaczenia najpierw
UWAGA kazde osobne połączenie nawet pomiędzy tym samym klientem a tym samym serwerem
Tworzy tzw tubę danych
*/

/* tworzenie tabel
CREATE TABLE dbo.NAZWA_TABELI( def_kolumny [,def_kolumny] )

def_kolumn => [kolumna | ograniczenie]
kolumna => nazwa_kolumny typ  NULL | NOT NULL [samoNUm] [ogr]
samoNum => IDENTITY pod warunkiem ze kolumna int NOT NULL
ogr => CONSTRAINT unikalna_nazwa_ogr TYP [ewPar]
TYP PRIMARY KEY | FOREIGN KEY
UWAGA Klucz Głowny TYLKO na kolumnach NOT NULL
Parametry np dla FOREIGN KEY do jakiej tabeli i jakiej kolumny
REFERENCES TabMast(kol_w_tab_master)

if object_id(N'Details') is not null
	drop table Details

if object_id(N'Master') is not null
	drop table master

CREATE TABLE dbo.Master
( master_id int NOT NULL IDENTITY CONSTRAINT PK_Master PRIMARY KEY -- kolumna samonum Kl.Gł
, nazwa nvarchar(100) NOT NULL
)
CREATE TABLE dbo.Details
(	det_id int NOT NULL IDENTITY CONSTRAINT PK_Details PRIMARY KEY -- kolumna samonum Kl.Gł
,	master_id int NOT NULL
,	nazwa  nvarchar(100) NOT NULL
,	CONSTRAINT FK_MASTER__DETAILS FOREIGN KEY (master_id) REFERENCES MASTER(master_id)
)

DECLARE @m_id int, @d_id int, @n int, @nazwa nvarchar(100)

INSERT INTO MASTER(nazwa) VALUES (N'MasterX')
SET @m_id = SCOPE_IDENTITY()

SET @n = 1
WHILE @n < 5
BEGIN
	SET @nazwa = N'Details no ' + REPLACE(STR(@n,4,0), N' ', N'')
	INSERT INTO Details(master_id, nazwa) VALUES (@m_id, @nazwa)
	SET @n = @n + 1
END

SELECT m.* FROM MASTER m
SELECT d.* FROM DEtails d

*/


/* tymczasowe tabele w Ms to zaczynają się od litery #
i object_id('#t') nie zadziała bo są trzymane w bazie tempdb
Tabele tymczasowe istnieją TYLKO w ramach danego połączenia
Automatycznie są niszczone po zamknięciu połączenia
*/
if object_id(N'tempdb..#test') is not null
	DROP TABLE #test


CREATE TABLE #test (id int not null, nazwa nvarchar(20) not null)
insert into #test (id, nazwa) VALUES (1, N'M.S')
SELECT t.* FROM #test t

/*
Operacje na tabelach dają zawsze nową tabelę
T -> op -> NowaTab

1. Wybór wierszy T -> ww (warunki na wiersze -> nowa tabela o tych samych kol co T
2. Wybór kolumn T -> wk (wybieramy kolumny z T lub stale lub wyrazenia) -> Tn 
		(tyle wierszy co T zródłowe)
3. Iloczyn kartezjanski T1 x T2 => Nt (sumę kolumn a T1 i T2 i iloczyn kartezjanski danych)

T1 (a, b) T2 (a2, b2) => aa2, ab2 ba2 bb2
T1n T2n => T1n * T2n
*/
-- SELECT wK FROM IlKart (lista tabel) [WHERE WW]
-- wadą jest to, że powinniśmy zaczunać od FROM 
/*
SELECT o.*
FROM osoby o

ALTER TABLE OSOBY ADD data_ur date null
UPDATE OSOBY SET data_ur = CONVERT(date, N'19991230', 112 /*YYYYMMDD*/) 
	WHERE id_osoby >=3

ALTER TABLE OSOBY ADD wiek AS convert(int, DATEDIFF(YY, GETDATE(), data_ur))
alter table osoby drop column wiek
ALTER TABLE OSOBY ADD wiek AS convert(int, DATEDIFF(YY,data_ur, GETDATE()))

SELECT o.*
FROM osoby o

insert into osoby (id_miasta, imię, nazwisko) VALUES (1, N'Anna', N'Stodolska')
insert into osoby (id_miasta, imię, nazwisko) VALUES (1, N'X', N'Stodolskiewicz')
insert into osoby (id_miasta, imię, nazwisko) VALUES (1, N'X', N'Stodolsk')

-- wszystkie osoby o imieniu Jacek lub maciej i nazwisku korytkowski
SELECT o.*
FROM osoby o
WHERE o.[imię] IN (N'Jacek',N'maciej') OR o.[nazwisko] IN (N'Korytkowski', N'Stodolski')

-- wszyscy w wieku powyzej 20 i ponizej 30 (>= <=)
SELECT o.*
FROM osoby o
WHERE (o.wiek is not null) AND (o.wiek >= 20 AND o.wiek <= 30)

/* warunki jak w kazdym jezyku od lewej do prawej
AND ma wyzszy priorytet niz OR - lepiej uzywac nawiasow albo wogole or nie tylko kol in (wart)
*/

SELECT o.*
FROM osoby o
WHERE (o.wiek is not null) AND (o.wiek BETWEEN 20 AND  30)

-- = 'cos' wyszukuje dokładnie taki tekst
-- szukanie ze wzorcem to LIKE
-- ANSI _ dowolny jeden znak
-- % dowolne znaki
SELECT o.*
FROM osoby o
WHERE o.[nazwisko] LIKE N'Stodolsk_'
/*
id_osoby    id_miasta   imię                 nazwisko                       imię_i_nazwisko          data_ur    wiek
----------- ----------- -------------------- ------------------------------ ------------------------ ---------- -----------
1           1           Maciej               Stodolski                      M. Stodolski             NULL       NULL
8           1           Anna                 Stodolska                      A. Stodolska             NULL       NULL

(2 row(s) affected)
*/
SELECT o.*
FROM osoby o
WHERE o.[nazwisko] LIKE N'Stodolsk%'
/*
id_osoby    id_miasta   imię                 nazwisko                       imię_i_nazwisko          data_ur    wiek
----------- ----------- -------------------- ------------------------------ ------------------------ ---------- -----------
1           1           Maciej               Stodolski                      M. Stodolski             NULL       NULL
6           1           X                    Stodolskiewicz                 X. Stodolskiewicz        NULL       NULL
7           1           X                    Stodolsk                       X. Stodolsk              NULL       NULL
8           1           Anna                 Stodolska                      A. Stodolska             NULL       NULL

(4 row(s) affected)

*/
-- osoby mające w imieniu literkę a
SELECT o.*
FROM osoby o
WHERE o.[imię] LIKE N'%a%'

/* WK */
SELECT o.id_osoby AS [ID]
,	convert(nvarchar(10), LEFT(o.[imię], 2) + N'. ' + LEFT(o.[nazwisko], 6))
					AS [cosik]
,	o.[imię]		AS [imie]
,	convert(bit, 1) AS [geniusz]
,	convert(bit, case when o.[imię] = N'Maciej' AND o.[nazwisko] = N'Stodolski'
					then 1 else 0 END) 
					AS [prawdziwy geniusz]
,	convert(bit, case when o.[imię] like N'%a' then 1 else 0 end)
					AS [prawdopodobnie imie zenskie]
FROM osoby o

SELECT w.* FROM WOJ w
SELECT m.* FROM MIASTA m

SELECT w.*, m.*
FROM woj w, miasta m

SELECT m.*, w.nazwa AS [nazwa_woj]
INTO #wynik
FROM woj w, miasta m
WHERE w.kod_woj = m.kod_woj -- klucz obcy pomiedzy miasta i woj

select etaty.* from etaty 

SELECT e.id_osoby, e.id_firmy, left(e.stanowisko,12) as stanowisko
	, STR(e.pensja, 5, 0) as [pensja]
	, convert(nchar(4), e.od, 112) AS od
	, convert(nchar(4), e.do, 112) AS do
	, o.imię_i_nazwisko
 FROM etaty e, firmy f, osoby o
 WHERE e.id_osoby = o.id_osoby AND e.id_firmy = f.nazwa_skr
 /*
 id_osoby    id_firmy stanowisko   pensja od   do   imię_i_nazwisko
----------- -------- ------------ ------ ---- ---- ------------------------
1           PW       Doktorant      600  1994 1998 M. Stodolski            
1           PW       Asystent      1600  1998 2000 M. Stodolski            
1           PW       Adjunkt       3200  2000 NULL M. Stodolski            
1           PW       Sprzątacz     2200  1999 NULL M. Stodolski            
1           HP       Konsultant   20000  2000 NULL M. Stodolski            
2           PW       Adjunkt       3200  2001 NULL J. Korytkowski          
1           PW       Magazynier    4200  2004 2004 M. Stodolski            
5           HP       Dyrektor     50000  2000 2002 J. Niepracujący         
1           FŁP      Kierownik     6200  2004 2004 M. Stodolski            
4           FŁP      Prezes       65200  2004 NULL K. Neptun               

(10 row(s) affected)
*/

SELECT e.id_osoby, e.id_firmy, left(e.stanowisko,12) as stanowisko
	, STR(e.pensja, 5, 0) as [pensja]
	, convert(nchar(4), e.od, 112) AS od
	, convert(nchar(4), e.do, 112) AS do
	, o.imię_i_nazwisko
	, mo.nazwa AS [miasto_os], mf.nazwa AS [miasto fi]
 FROM etaty e, firmy f, osoby o, miasta mo, miasta mf
 WHERE e.id_osoby = o.id_osoby AND e.id_firmy = f.nazwa_skr
 AND o.id_miasta = mo.id_miasta and f.id_miasta = mf.id_miasta

 /* nowszy standard z JOIN 
 ** w innych SQL nie mozna napisac samego JOIN trzeba INNER JOIN
 */
 SELECT e.id_osoby, e.id_firmy, left(e.stanowisko,12) as stanowisko
	, STR(e.pensja, 5, 0) as [pensja]
	, convert(nchar(4), e.od, 112) AS od
	, convert(nchar(4), e.do, 112) AS do
	, o.imię_i_nazwisko
	, mo.nazwa AS [miasto_os], mf.nazwa AS [miasto fi]
 FROM etaty e
 join firmy f ON (e.id_firmy = f.nazwa_skr)
 JOIN osoby o ON (e.id_osoby = o.id_osoby)
 JOIN miasta mo ON (o.id_miasta = mo.id_miasta)
 JOIN miasta mf ON (f.id_miasta = mf.id_miasta)


 /*
 zakładamy ze jak NULL w DO to aktualny etat
 Jak nie NULL w DO to ze archiwalny - niewazne jaka data tam bedzie 
 */

 /* aktualne etaty osób z warszawy o pensji pomiędzy 5 a 8 tys 
 */

 /*
Z1.1 Wybrac dane z tabel etaty, osoby TYLKO osoby o imieniu I1, I2, I3 (i1 lub i2 lub i3)
(wybieracie sami Państwo jakie imiona) tylko aktualne ETATY (DO IS NULL)
i pensja z przedziału X i Y, stanowiska 2 rózne - wybrać 2 spośród jakich wybieramy
Proponuję używać IN zamiast OR
*/
*/

SELECT e.*
FROM etaty e
 JOIN OSOBY o ON (e.id_osoby = o.id_osoby)
WHERE 
	o.imie IN (N'Karol', N'Paweł', N'Anna')
	AND e.DO IS NULL
	AND PENSIA  BETWEEN 7000 AND  12000
	AND e.STANOWISKO IN (N'Tester', N'Inżynier')


/*
ID_OSOBY ID_FIRMY STANOWISKO    PENSJA  OD          DO          ID_ETATU
-------- -------- ------------- ------- ---------- ---------- ----------
5        SCH      Inżynier      8500    2022-06-01 NULL        6

Tłumaczenie: Anna - Asystent(nie Tester lub Inżynier )
Paweł  pensia nie znajduje się w poszukiwanym przedziałe
*/


/*
==============================================================
Z1.2 wybieramy dane ze wszystkich 5 tabel etaty, osoby, firmy, miasta, woj
pokazujemy tylko etaty ze firma jest w mieście, którego nazwa zaczyna się od liter X
a osoba mieszka w mieście którego nazwa zaczyna się na Y (X i Y sami Państwo proponujecie)
Proszę skorzystać z ostatniego zapytania z wykłądu

*/

SELECT e.*
FROM ETATY e
JOIN OSOBY o ON (o.ID_OSOBY = e.ID_OSOBY)
 JOIN FIRMY f ON (e.id_firmy = f.nazwa_skr)
 JOIN MIASTA m ON (f.ID_MIASTA = m.ID_MIASTA)
 JOIN MIASTA mo ON (mo.ID_MIASTA = o.ID_MIASTA)
 JOIN WOJ w ON (w.KOD_WOJ = m.KOD_WOJ)
WHERE m.NAZWA LIKE N'W%'
AND mo.NAZWA LIKE N'K%'

/*
ID_FIRMY  NAZWA_SKR  STANOWISKO      PENSIA  OD          DO          ID_ETATU
--------- ----------  --------------  ------  ----------  ----------  --------
5         SCH        Inżynier        8500    2022-06-01  NULL       6
7         PW         Specjalista     7000    2023-01-01  NULL       8
9         HP         Administrator   7500    2022-02-01  NULL       9
*/

