-- Data Query Language
-- * wildd card that represents all the columns

SELECT * FROM web_events;

SELECT * FROM accounts;

SELECT * FROM orders;

SELECT * FROM region;

SELECT * FROM sales_reps;

--Fetch specific columns in account table

SELECT name, website, primary_poc
FROM accounts;

-- Fetch specific columns in account table and limit no of rows to 20

SELECT name, website, primary_poc
FROM accounts
LIMIT 20;

-- Fetch specific columns in orders table and limit no of rows to 50

SELECT account_id, occurred_at, poster_amt_usd, total_amt_usd
FROM orders
LIMIT 50;

-- Fetch records in order table orders table and sort the records based on total_amt_usd from highest to lowest

SELECT *
FROM orders
ORDER BY total_amt_usd DESC;

-- Top 20 based on total_amt_usd

SELECT occurred_at, total, total_amt_usd
FROM orders
ORDER BY total_amt_usd DESC
LIMIT 20;

-- filter all the orders with total_amt_usd at 20k

SELECT occurred_at, total, total_amt_usd
FROM orders
WHERE total_amt_usd > 20000
ORDER BY total_amt_usd DESC;

-- Filter the account table to all the information about Ford Motor

SELECT * FROM accounts

WHERE name = 'Ford Motor';

--Filter the account table to return all the info aboutExxon Mobil, Ford Motor

SELECT * From accounts

WHERE name IN ('Exxon Mobil', 'Ford Mobil');


SELECT * From accounts

WHERE name NOT IN ('Exxon Mobil', 'Ford Mobil');


-- Filter the accounts table to return all the info about accounts whose account name that starts with letter a

SELECT *

FROM accounts

WHERE name LIKE 'A%';


SELECT *

FROM accounts

WHERE name LIKE 'App%';


SELECT *

FROM orders;

SELECT *

FROM region;


SELECT *

FROM sales_reps;


SELECT * FROM region;


SELECT * FROM sales_reps;


__ Fetch specific colums in the accounts table

SELECT name, website ,primary_poc

FROM accounts


__fetch specific colums in the acct table and limit the no of rows to 20  

SELECT name, website , primary_poc

FROM accounts

LIMIT 20;


-- fetch specific columns in the orders table; limit the the number of rows to 50

SELECT account_id, occurred_at, poster_amt_usd, total_amt_usd

FROM orders

LIMIT 50;


-- Fetch the records in the orders table and sort the records based on total_amt_usd from highest to lowest

SELECT * 

FROM orders

ORDER BY total_amt_usd DESC;


__ Top 20 orders based on total_amt_usd

SELECT occurred_at,total,total_amt_usd

FROM orders

ORDER BY total_amt_usd DESC

LIMIT 20;


-- Filter the orders that have a total_amt_usd greater than 20k

SELECT occurred_at, total, total_amt_usd

FROM orders 

WHERE total_amt_usd > 20000

ORDER BY total_amt_usd DESC;


--logical operator (OR)


SELECT *FROM accounts

WHERE name LIKE 'A%'

OR name LIKE 'D%'

OR name LIKE 'F%';


--filter the orders table to return all the records where total quantity is greater than 200 and total_amt_usd is greater than 20000


SELECT * FROM  orders

WHERE total > 200 AND total_amt_usd > 20000;


-- filter the orders table to return records where the total quantity ordered is between 200 and 500


SELECT * FROM orders

WHERE total BETWEEN 200 and 500;


SELECT * FROM orders

WHERE total >= 200 AND total >= 500;


--Derived Columns
SELECT *
FROM orders
LIMIT 10;


Arithmetic Operators
SELECT account_id,occurred_at,total,total_amt_usd,ROUND((total_amt_usd/total), 2) AS total_amt_usd
FROM orders
WHERE total !=0;-- where total is not equal to zero


SELECT account_id,occurred_at,total_amt_usd,total,
       (total * total_amt_usd) AS Revenue
FROM orders;


---Aggregation: COUNT,SUM,AVG,MIN,MAX

--What is the date range for orders in the orders table
SELECT MIN(occurred_at) AS start_date,
       MAX(occurred_at) AS end_date
FROM orders;


--How many orders were made between 04 Dec 2013 to 02 Jan 2017
SELECT COUNT(*) AS total_num_orders--aesterick means use any column of choice to count
FROM orders;


--How many items have we sold and average no of items ordered between 04 Dec 2013 to 02 Jan 2017
SELECT SUM (total) AS total_no_items_sold,
       ROUND(AVG(total),0) AS avg_no_items_per_order,
	   MIN(occurred_at) AS start_date,
       MAX(occurred_at) AS end_date
FROM orders;


SELECT MIN(occurred_at) AS start_date, 
       MAX(occurred_at) AS end_date,
       SUM(total) total_no_of_items_sold, 
       ROUND(AVG(total), 0) avg_no_of_items_ordered
FROM orders
WHERE occurred_at BETWEEN '2013-12-04' AND '2017-01-02';


-- Fetch the total quantity of items ordered per account
SELECT account_id, SUM(total) total_quantity_ordered
FROM orders
GROUP BY account_id
ORDER BY total_quantity_ordered DESC;
