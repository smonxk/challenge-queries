SELECT COUNT(*) FROM payment
WHERE amount > 5;
-- Kolik plateb presahlo velikost 5$?

SELECT COUNT(*) FROM actor
WHERE first_name LIKE 'P%';
--Kolika hercum zacina jmeno na P? (popr. lze i ILIKE)

SELECT COUNT (DISTINCT (district)) FROM address;
-- Z kolika okresu jsou zakaznici?

SELECT DISTINCT (district) FROM address;
--Jmena okresu predchoziho dotazu.

SELECT COUNT(*) FROM film 
WHERE rating='R' AND
replacement_cost BETWEEN 5 AND 15;
--Pocet R-rated filmu, jejichz nahrada stoji mezi 5$ a 15$?

SELECT COUNT(*) FROM film 
WHERE title LIKE '%Truman%';
-- Kolik filmu ma v nazvu Truman?

-- Ukaž ID zákazníků a kolik celkem utratili se zaměstnancem s id 2. Utracená částka musí být větší než 110 dolarů.
SELECT customer_id, SUM(amount) FROM payment
WHERE staff_id = 2
GROUP BY customer_id
HAVING SUM(amount) > 110;

-- Kolik filmů začíná s písmenem 1
SELECT COUNT(*) FROM film
WHERE title LIKE 'J%';

--DATABÁZE 2


-- Který zákazník má jméno začínající na E a ID adresy nižší než 500?
SELECT first_name, last_name FROM customer
WHERE first_name LIKE 'E%' AND  address_id < 500
ORDER BY customer_id DESC
LIMIT 1;

SELECT * FROM cd.facilities;
-- Dotaz na data tabulky facilities.

SELECT name AS "Facility name",
membercost AS "Price per member",
FROM cd.facilities;
--Jaká jsou všechna dostupná zařízení a jejich ceny pro členy?

SELECT * FROM cd.facilities
WHERE membercost <> 0;
--Která zařízení požaadují, aby členové platili za vstup?

SELECT facid, name, membercost,
monthlymaintenance
FROM cd.facilities
WHERE membercost <> 0
AND membercost < monthlymaintenance /50;
-- Seznam zařízení, jejichž cena pro členy je méně než 1/50 ceny měsíční 
-- údržby

SELECT * FROM cd.facilities
WHERE name LIKE '%Tennis%';
-- Seznam zařízení, jejichž název obsahuje Tennis.

SELECT * FROM cd.facilities
WHERE facid IN (1,5);
-- Seznam zařízení, jejichž ID je buďto 1 nebo 5.

SELECT memid, surname, firstname, joindate FROM cd.members
WHERE joindate IN 
(
	SELECT joindate FROM cd.members
	
	WHERE TO_CHAR(joindate, 'MONTH YYYY')
	>= 'SEPTEMBER 2012'

);
 --Vyber ty členy, kteří se připojili po začátku Září 2012. Zobraz jejich
 -- id, příjmení, křestní jméno a datum připojení. 
 
SELECT DISTINCT surname FROM cd.members
ORDER BY surname ASC
LIMIT 10;
--Seřaď prvních deset příjmení abecedně (počítá se i GUEST);

SELECT joindate FROM cd.members
ORDER BY joindate DESC
LIMIT 1;
--Nejnovější člen

SELECT COUNT(*) FROM cd.facilities
WHERE guestcost >= 10;
--Počet zařízení, ve kterém vstup hosta stojí více jak 10 (brambor nebo dolarů? není uvedeno)

SELECT f.name, SUM(b.slots) FROM cd.bookings AS b
JOIN cd.facilities AS f ON b.facid = f.facid
WHERE b.starttime in (
	SELECT starttime FROM cd.bookings 
	WHERE TO_CHAR(b.starttime, 'month YYYY') = 'september 2012'
)
GROUP BY(f.name)
-- Ukaž seznam zařízení a jejich celkových rezervací za září roku 2012

SELECT f.facid, SUM(b.slots) as total_slots FROM cd.bookings AS b
JOIN cd.facilities AS f ON b.facid = f.facid
GROUP BY(f.facid)
HAVING SUM(b.slots) > 1000;
--Ukaž ta zařízení, jejichž celkový počet rezervací je více než 1000.


SELECT b.starttime AS "start" , f.name
FROM cd.bookings AS b
JOIN cd.facilities AS f ON
b.facid = f.facid
WHERE TO_CHAR(starttime, 'YYYY-MM-DD') = '2012-09-21'
AND f.name LIKE 'Tennis Court%'
ORDER BY TO_CHAR(starttime,'HH24 MI SS');
--Seznam začátků rezervací pro tenisové kurty, jejichž datum je
--2012-09-21. Seřaď tento seznam dle času.

SELECT starttime FROM cd.bookings AS b
JOIN cd.members AS m
ON b.memid = m.memid
WHERE m.firstname = 'David' AND m.surname = 'Farrell';
--Seznam začátků rezervací, které byly vytvořeny členy se jménem David Farrell

