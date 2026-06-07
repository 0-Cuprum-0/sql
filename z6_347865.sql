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


IF OBJECT_ID(N'PRZYP_CECHY') IS NOT NULL
BEGIN
    DROP TABLE PRZYP_CECHY
END
GO


IF OBJECT_ID(N'CECHY_DLA_OSOB') IS NOT NULL
BEGIN
    DROP TABLE CECHY_DLA_OSOB
END
GO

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
Z4 ==================================================================================================================
*/

/*
Anastasiya, Kryvetskaya, 347865 czwartek 12.00
*/
CREATE TABLE CECHY_DLA_OSOB 
(	id_cechy int NOT NULL IDENTITY CONSTRAINT PK_CECHY_DLA_OSOB PRIMARY KEY

,	opis nvarchar(40)	NOT NULL )



CREATE TABLE PRZYP_CECHY 
(ID_CECHY   int NOT NULL 
			CONSTRAINT cecha_id FOREIGN KEY REFERENCES CECHY_DLA_OSOB(id_cechy)
,	ID_OSOBY	int NOT NULL 
			CONSTRAINT fk_id_osoby_cechy FOREIGN KEY 
			REFERENCES OSOBY(ID_OSOBY)
, CONSTRAINT pk_przyp_cechy PRIMARY KEY (id_cechy, id_osoby)

)

INSERT INTO CECHY_DLA_OSOB (opis) VALUES 
(N'Java poz. średni'), (N'Miły'), (N'Przystojny'), 
(N'Dobrze gotuje'), (N'Punktualny'), (N'Zna SQL'), 
(N'C++ ekspert'), (N'Pracowity'), (N'Zna j. angielski'), 
(N'Komunikatywny'), (N'Prawo jazdy kat. B'), (N'Kreatywny'), 
(N'Lubi psy'), (N'Szybko się uczy'), (N'Python poz. podstawowy');


-- Maciej Stodolski 
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (1, @id_ms); -- Java
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (6, @id_ms); -- SQL
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (8, @id_ms); -- Pracowity
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (12, @id_ms); -- Kreatywny
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (14, @id_ms); -- Szybko się uczy

-- Jacek K
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (2, @id_jk1); -- Miły
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (11, @id_jk1); -- Prawo jazdy

-- Król Neptun
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (3, @kr_n); -- Przystojny
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (4, @kr_n); -- Dobrze gotuje
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (10, @kr_n); -- Komunikatywny

-- Kiril Kucharew
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (7, @id_kir); -- C++ ekspert
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (9, @id_kir); -- J. angielski





-- Ola Zielona 
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (13, @id_ola); -- Lubi psy


-- Adam Czarny 
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (15, @id_ad); -- Python
INSERT INTO PRZYP_CECHY (ID_CECHY, ID_OSOBY) VALUES (5, @id_ad);  -- Punktualny


select CECHY_DLA_OSOB.* from CECHY_DLA_OSOB

/*
id_cechy    opis
----------- ----------------------------------------
1           Java poz. średni
2           Miły
3           Przystojny
4           Dobrze gotuje
5           Punktualny
6           Zna SQL
7           C++ ekspert
8           Pracowity
9           Zna j. angielski
10          Komunikatywny
11          Prawo jazdy kat. B
12          Kreatywny
13          Lubi psy
14          Szybko się uczy
15          Python poz. podstawowy

(15 rows affected)

*/


SELECT o.ID_OSOBY, o.ID_MIASTA, o.imie, o.NAZWISKO, o.imie_i_nazwisko
FROM OSOBY o
JOIN PRZYP_CECHY p ON o.ID_OSOBY = p.ID_OSOBY
JOIN CECHY_DLA_OSOB c ON p.ID_CECHY = c.id_cechy
WHERE c.opis IN (N'Przystojny', N'Komunikatywny', N'Dobrze gotuje')
GROUP BY o.ID_OSOBY, o.ID_MIASTA, o.imie, o.NAZWISKO, o.imie_i_nazwisko
HAVING COUNT(DISTINCT c.id_cechy) = 3;

/*
ID_OSOBY    ID_MIASTA   imie                                     NAZWISKO                                 imie_i_nazwisko
----------- ----------- ---------------------------------------- ---------------------------------------- -----------------------
3           2           król                                     Neptun                                   k. Neptun

(1 row affected)
*/


SELECT 
    o.ID_OSOBY, 
    o.imie_i_nazwisko, 
    COUNT(c.id_cechy) AS ile_cech_pasuje
FROM dbo.OSOBY o

LEFT OUTER JOIN PRZYP_CECHY p ON o.ID_OSOBY = p.ID_OSOBY

LEFT OUTER JOIN CECHY_DLA_OSOB c ON p.ID_CECHY = c.id_cechy 
    AND c.opis IN (
        N'Przystojny', 
        N'Komunikatywny', 
        N'Dobrze gotuje',
        N'Zna SQL', 
        N'Pracowity', 
        N'Kreatywny', 
        N'Szybko się uczy'
    )
GROUP BY 
    o.ID_OSOBY, 
    o.imie_i_nazwisko
ORDER BY 
    ile_cech_pasuje DESC


	/*
	ID_OSOBY    imie_i_nazwisko         ile_cech_pasuje
----------- ----------------------- ---------------
1           M. Stodolski            4
3           k. Neptun               3
4           K. Kucharew             0
5           K. Nawrocki             0
6           P. Mosowski             0
7           A. Jakubiak             0
8           E. Czerwona             0
9           O. Zielona              0
10          A. Czarny               0
11          P. Orzeł                0
12          S. Waza                 0
13          O. Kulik                0
14          A. Kirimowa             0
2           J. K                    0
Warning: Null value is eliminated by an aggregate or other SET operation.

(14 rows affected)
	*/


/*
Z6===========================================================================================================


4.5.26

*/

ALTER TABLE MIASTA 
ADD  ile_osob int not null default 0;
go

select * from miasta;


/*
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   0
2           MAZ     Warszawa                                 0
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   0
5           LUB     Terespol                                 0
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   0
9           POM     Wrocław                                  0
10          POM     Kielce                                   0
11          MAZ     Piaseczno                                0

(11 rows affected)

*/

SELECT   m.ID_MIASTA ,o.id_osoby 
FROM miasta m
JOIN osoby o on m.ID_MIASTA = o.ID_MIASTA
group by m.ID_MIASTA,  o.id_osoby


 UPDATE miasta
	SET ile_osob =  xx.COUNT
	FROM miasta 
	join (SELECT o.id_miasta, COUNT(o.ID_OSOBY)  AS count FROM osoby o
			GROUP BY o.ID_MIASTA
		) XX ON (xx.ID_MIASTA = miasta.ID_MIASTA)

select * from MIASTA

INSERT INTO MIASTA (KOD_WOJ, NAZWA, ile_osob) 
VALUES (N'MAZ', N'Stare1', 5), (N'OPO', N'Stare2', 6);
go

/*
(2 rows affected)

(2 rows affected)
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 3
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                0
12          MAZ     Stare1                                   5
13          OPO     Stare2                                   6
14          MAZ     NoweMiasto                               0
15          LUB     NoweMiasto2                              0

(15 rows affected)
*/
go

CREATE TRIGGER INSERT_NEW_MIASTO ON MIASTA FOR INSERT
AS 
BEGIN
	UPDATE m
	SET m.ile_osob = 0
	FROM miasta m
	JOIN inserted i ON (i.id_miasta = m.id_miasta)
	WHERE NOT (i.ile_osob = 0)

END;
go


INSERT INTO MIASTA (KOD_WOJ, NAZWA, ile_osob) VALUES (N'MAZ', N'NoweMiasto', 400000),
 (N'LUB', N'NoweMiasto2', 3985476)
select * from miasta;


/*
(2 rows affected)

(2 rows affected)
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 3
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                0
12          MAZ     NoweMiasto                               0
13          LUB     NoweMiasto2                              0

(13 rows affected)

*/


/*

Z7=============================================================================================================================================
*/
GO

CREATE TRIGGER UPDATE_NEW_MIASTO ON MIASTA FOR UPDATE
AS 
BEGIN

	IF EXISTS (
		SELECT m.ile_osob
		FROM miasta m
		JOIN inserted i ON (i.id_miasta = m.id_miasta)
		WHERE (i.ile_osob < 0)
	)
		BEGIN
		
		RAISERROR(N'Nie można wstawiać < 0 ludzi', 16, 3)
		ROLLBACK TRAN 
	END
		

END;
go


/*
UPDATE MIASTA SET ile_osob = -324 WHERE NAZWA = N'NoweMiasto2'
select * from miasta;
*/
/*
Msg 50000, Level 16, State 3, Procedure UPDATE_NEW_MIASTO, Line 14 [Batch Start Line 689]
Nie można wstawiać < 0 ludzi
Msg 3609, Level 16, State 1, Line 693
The transaction ended in the trigger. The batch has been aborted.
*/




/*
UPDATE MIASTA SET ile_osob = 324 WHERE NAZWA = N'NoweMiasto2'
select * from miasta;

*/


GO

CREATE TRIGGER dbo.OSOBY_MIASTA_INS_UP_DEL ON osoby FOR UPDATE, INSERT, DELETE
AS
	/* wycofuje sie z tego co było
	*/
	UPDATE miasta
		SET ile_osob =  miasta.ile_osob  - xx.SUMA
		FROM miasta 
		join (SELECT x.id_miasta, COUNT(*)  AS SUMA 
				FROM deleted x
				GROUP BY x.id_miasta
			) XX ON (xx.id_miasta = miasta.id_miasta)

	UPDATE miasta
		SET ile_osob =  miasta.ile_osob  + xx.SUMA
		FROM miasta 
		join (SELECT x.id_miasta, COUNT(*)  AS SUMA 
				FROM inserted x
				GROUP BY x.id_miasta
			) XX ON (xx.id_miasta = miasta.id_miasta)

GO



INSERT INTO MIASTA (NAZWA,KOD_WOJ, ile_osob) VALUES (N'Gdynia', N'LOD', 124);
select * from miasta;


/*
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 3
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                0
12          MAZ     Stare1                                   5
13          OPO     Stare2                                   6
14          MAZ     NoweMiasto                               0
15          LUB     NoweMiasto2                              0
16          LOD     Gdynia                                   0

(16 rows affected)


*/


INSERT INTO OSOBY (ID_MIASTA, imie, NAZWISKO)
VALUES (2, N'Staś', N'Geniusz' )
, (11, N'Karol', N'Niesamowity')
, (2, N'Kira', N'Wesoła')
, (11, N'Ania', N'Mądra')
, (2, N'Sonia', N'Piękna')

select * from miasta;

/*
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 6
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                2
12          MAZ     Stare1                                   5
13          OPO     Stare2                                   6
14          MAZ     NoweMiasto                               0
15          LUB     NoweMiasto2                              0
16          LOD     Gdynia                                   0

(16 rows affected)


*/

DELETE FROM OSOBY WHERE imie IN ( N'Sonia', N'Ania')


select * from miasta;


/*
ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 5
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                1
12          MAZ     Stare1                                   5
13          OPO     Stare2                                   6
14          MAZ     NoweMiasto                               0
15          LUB     NoweMiasto2                              0
16          LOD     Gdynia                                   0

(16 rows affected)

*/

UPDATE OSOBY SET ID_MIASTA = 2 WHERE ID_MIASTA = 11

select * from miasta;


/*

ID_MIASTA   KOD_WOJ NAZWA                                    ile_osob
----------- ------- ---------------------------------------- -----------
1           MAZ     Wesoła                                   3
2           MAZ     Warszawa                                 6
3           POM     Gdańsk                                   0
4           LBI     Lublin                                   1
5           LUB     Terespol                                 2
6           SWI     Szczecin                                 0
7           LBI     Rzeszów                                  0
8           POM     Kraków                                   1
9           POM     Wrocław                                  2
10          POM     Kielce                                   2
11          MAZ     Piaseczno                                0
12          MAZ     Stare1                                   5
13          OPO     Stare2                                   6
14          MAZ     NoweMiasto                               0
15          LUB     NoweMiasto2                              0
16          LOD     Gdynia                                   0

(16 rows affected)
*/