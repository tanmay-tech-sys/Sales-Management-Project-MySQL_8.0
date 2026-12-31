
-- 1.write a query(waq) to create salespeople table.
CREATE TABLE salespeople (
 snum INT(5) PRIMARY KEY,
 sname CHAR(15),
 city VARCHAR(39),
 comm DECIMAL(11,2)
 );
 
-- 2.WAQ to add 20 records only using multiple record style.
INSERT INTO salespeople
 (snum, sname, city, comm)
 VALUES
 (1001, 'James', 'London', 0.15),
 (1002, 'Robert', 'Alaska', 0.12),
 (1003, 'William', 'Rairangpur', 0.10),
 (1004, 'David', 'Paris', 0.13),
 (1005, 'John', 'Mumbai', NULL),
 (1006, 'Michael', 'London', 0.14),
 (1007, 'Daniel', 'Tokyo', 0.11),
 (1008, 'Thomas', 'Delhi', NULL),
 (1009, 'Richard', 'New York', 0.16),
 (1010, 'Joseph', 'Alaska', 0.12),
 (1011, 'Charles', 'Sydney', 0.10),
 (1012, 'Christopher', 'Dubai', NULL),
 (1013, 'Matthew', 'London', 0.15),
 (1014, 'Anthony', 'Rairangpur', 0.09),
 (1015, 'Mark', 'Singapore', 0.13),
 (1016, 'Donald', 'Toronto', NULL),
 (1017, 'Steven', 'Alaska', 0.14),
 (1018, 'Paul', 'Berlin', 0.11),
 (1019, 'Andrew', 'Kolkata', 0.12),
 (1020, 'Joshua', 'Rome', NULL);
 
 
-- 3.Permanently saves all tuples.
commit;


-- 4.Display all records in a Table.
select * from salespeople;


-- 5.Display all sales people who are posted in London and your Hometown.
select sname from salespeople
 where city ='london';


--  6.Display today's date.
select sysdate();


-- 7.Display the structure of Table.
desc salespeople;
 
 
-- 8.Count the total no. of salespeople working with you.
select count(sname) from salespeople;


-- 9.Add employees.
INSERT INTO salespeople
 VALUES (1021, 'Rohan', 'Pune', NULL);
 
 
-- 10.Display all sales people who didn't get commision.
select sname,comm from salespeople
 where comm is null;
 
 
-- 11.WAQ where you display total no. of salespeople and total no. of commision working with us with respective addings.
select count(sname), count(comm) from salespeople;


-- 12.Display snum,sname (upper case) and city(lower case).
select snum,upper(sname),lower(city)
from salespeople;


-- 13.WAQ for person working in alaska has resigned.
select sname from salespeople
where city='alaska';


-- 14.WAQ for person who working in alaska has taken back again
select sname from salespeople
 where city='alaska';
 
 
-- 16.WAQ to store a string called I am bill gates of india and gates should be fetched out of String.
SELECT SUBSTR('I am bill gates of india', 11, 5) AS result;


-- 17.Display all salespeople who have been given a posting.
select sname from salespeople
where city is not null;


-- 18.Remove all records from table and bring it back.
delete from salespeople;
select * from salespeople;


-- 19.WAQ to display emp no. 1001 and 1009.(Do not display commision attribute).
select snum,sname,city from salespeople
where snum in (1001,1009);


-- 20.WAQ where you display sname,snum and cities.Sname should be printed in titlecase and city in Lowercase.
SELECT
CONCAT(UPPER(LEFT(sname,1)), LOWER(SUBSTRING(sname,2))) as 'Titlecase',
 LOWER(city)
 FROM salespeople;
 
 
-- 21. Print only city,name and salesman number from Salespeople.
select city,sname,snum from salespeople;


-- 22.Print all salespeople across globe except USA.
select * from salespeople
where city not in ("new york"); 




