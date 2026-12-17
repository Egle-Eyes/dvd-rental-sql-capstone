 -- Capstone Project — DVD Rental Database

-- =========================================
-- Section 1: DDL and DML (Scenario-Based)
-- =========================================

/*

Scenario 1: A new customer walks into the store to rent a movie. You need to capture all the necessary information.

*/

--1. Write the DDL to create a new temporary table called new_customer with appropriate fields (first_name, last_name, email, address_id, active, etc.).

CREATE TEMP TABLE new_customer(
	first_name VARCHAR(45), 
	last_name VARCHAR(45), 
	email VARCHAR(50), 
	address_id INT, 
	active INT
)

-- 2. Insert a record for the new customer into the new_customer table.

INSERT INTO new_customer(
	first_name, 
	last_name, 
	email, 
	address_id, 
	active
)
	
VALUES 
	('Edmealem','Gashaw','edmegashaw2000@gmail.com',500,1),
	('Jemal','Mohammed','jemalmohammed501103@gmail.com',501,1);

-- 3. Insert the customer into the main customer table based on the record in new_customer.

/* 
To check whether a column like customer_id, store_id make increment automatically or not.

SELECT
    column_name,
    data_type,
    column_default,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'customer'
ORDER BY ordinal_position;

then this sql code verify that the customer_id is created as
	customer_id INTEGER
    DEFAULT nextval('customer_customer_id_seq'::regclass)
but not : customer_id SERIAL
we can check it is wether serial or not by this code: SELECT pg_get_serial_sequence('customer', 'customer_id');
*/

INSERT INTO customer(
	store_id,
	first_name,
	last_name,
	email,
	address_id,
	active	
)

SELECT 
	1,
	first_name,
	last_name,
	email,
	address_id,
	active	
FROM new_customer;
	
-- 4. Simulate a new rental:
-- Insert a new record into the rental table for this customer, including rental date, inventory_id (assume it's available), and staff_id.

INSERT INTO rental (
	rental_date,
	inventory_id,
	customer_id,
	staff_id	
)
VALUES 
	(CURRENT_DATE,111,600,1),
	(CURRENT_DATE,222,601,2)

--- 5. Insert a corresponding payment record into the payment table for this rental, recording the amount and payment date.

INSERT INTO payment (
 	customer_id,
	 staff_id,
	 rental_id,
	 amount,
	 payment_date
)

VALUES 
	(600,1,16050,10,CURRENT_DATE),
	(601,2,16051,11,CURRENT_DATE)
	
/*
Scenario 2: A new film is released and needs to be added to the system.
*/

SELECT *
FROM address


-- 6. Create a temporary table new_film with fields such as title, description, release_year, language_id, rental_duration, rental_rate, length, replacement_cost, and rating.

/*
The release year is Domain defined so, we have to check the range given to this domain. by using
SELECT 
    conname,
    pg_get_constraintdef(oid) AS constraint_definition
FROM pg_constraint
WHERE contypid = 'year'::regtype;

SELECT pg_get_constraintdef(oid)
FROM pg_constraint
WHERE contypid = 'year'::regtype;

*/

CREATE TEMP TABLE new_film (
	title VARCHAR(255), 
	description TEXT, 
	release_year YEAR,
	language_id INT, 
	rental_duration INT, 
	rental_rate NUMERIC(4,2), 
	length INT, 
	replacement_cost NUMERIC(5,2), 
	rating MPAA_rating
)

-- 7. Insert a record for the new film into new_film table.

INSERT INTO new_film (
    title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating
)

VALUES
	('Avatar: Fire and Ash',
    'The Na''vi face new challenges and conflicts on the world of Pandora.',
    2025,
    1,
    2,
    5.8,
    192,
    20.99,
    'PG-13'),
	('Project Hail Mary',
    'A lone astronaut awakens far from Earth and must solve a scientific mystery to save humanity.',
    2026,
    1,
    4,
    4.3,
    165,
    25.99,
    'NC-17')

SELECT *
FROM new_film

-- 8. Insert the new film into the main film table using the data from new_film.

INSERT INTO film (
	title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating
)

SELECT 
	title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating
FROM new_film;

SELECT
    column_name,
    data_type,
    column_default,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'film'
ORDER BY ordinal_position;

	
9. Add inventory: insert 3 available copies of this new film into the inventory table, assigning them to different store locations.

INSERT INTO inventory(
	film_id,
	store_id	
)
VALUES 
	(1001,1),
	(1001,2),
	(1001,1),
	(1002,1),
	(1002,2),
	(1002,1)
	
-- ================================================================================================================
-- Section 2: DQL — Data Query Language (SELECT, WHERE, Aggregates, GROUP BY, HAVING, ORDER BY, JOINS, Subqueries)
-- =================================================================================================================

/*
General Analysis
*/
-- 8. List the top 10 longest movies along with their length and title.

SELECT 
	length, 
	title
FROM film
ORDER BY length DESC
LIMIT 10;

-- 9. Find all customers who have rented more than 10 movies.

-- way 1
SELECT 
	COUNT(customer_id) AS "Total_Rental",
	customer_id
FROM rental
GROUP BY customer_id 
HAVING COUNT(customer_id)  >10
ORDER BY COUNT(customer_id) DESC;
-- way 2
SELECT 
	c.first_name,
	COUNT(r.customer_id) AS "Total_Rental"
FROM customer AS c
INNER JOIN rental AS r
	ON c.customer_id = r.customer_id
GROUP BY c.customer_id
HAVING COUNT(r.customer_id) >10
ORDER BY COUNT(r.customer_id) DESC

-- 10. Get the average rental rate for each movie rating (G, PG, R, etc.).

SELECT 
	AVG(rental_rate) AS "Average rental Rate",
	rating
FROM film
GROUP BY rating

-- 11. Find the top 5 cities with the most customers.

SELECT 
	city,
	COUNT(customer_id)
FROM city AS ci
INNER JOIN address AS a
	ON ci.city_id = a.city_id
INNER JOIN customer AS cu
	ON a.address_id = cu.address_id
GROUP BY city
ORDER BY COUNT(customer_id) DESC
LIMIT 5;

-- 12. Show the total revenue (payment amount) collected by each staff member.

SELECT 
	SUM(COALESCE(p.amount,0)) AS "Total Revenue", -- COALESCE here is to add in good manner with out error when the amount is null.
	p.staff_id
FROM payment AS p
LEFT JOIN staff AS s
	ON p.staff_id = s.staff_id
GROUP BY p.staff_id

-- 13. Retrieve the 10 most rented films along with how many times each was rented.

SELECT 
	title,
	COUNT(r.customer_id) AS "Total Rental",
	COUNT(f.title)
FROM film AS f
LEFT JOIN inventory AS i
	ON f.film_id = i.film_id
LEFT JOIN rental AS r
	ON i.inventory_id = r.inventory_id
LEFT JOIN customer AS c
	ON r.customer_id = c.customer_id 
GROUP BY title
ORDER BY COUNT(r.customer_id) DESC
LIMIT 10;

14. Find the customer who has spent the most in total payments.

SELECT 
	c.customer_id, 
	c.first_name,
	c.last_name,
	SUM(amount) AS "Total Payment"
FROM customer AS c
LEFT JOIN payment AS p
	ON c.customer_id = p.customer_id
GROUP BY 
	c.customer_id	
ORDER BY SUM(amount) DESC
LIMIT 1;

/*
SQL Standard Rule: Normally, every column in the SELECT list that isn’t inside an aggregate function (SUM, MAX, etc.) must appear in the GROUP BY.

But in practice: Many SQL engines (like PostgreSQL, MySQL with ONLY_FULL_GROUP_BY disabled, SQLite) allow you to select columns that are functionally dependent on the GROUP BY column.

In our case:

c.customer_id is the grouping key.

c.first_name and c.last_name are functionally dependent on customer_id (because each customer_id corresponds to exactly one first_name and last_name).

The database knows those values are uniquely determined by the grouped column, so it allows them without explicitly listing them in GROUP BY.
*/


15. List all movies that have never been rented.

-- NOT EXISTS = "There is no matching record anywhere."

SELECT f.film_id, f.title
FROM film AS f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory AS i
    INNER JOIN rental AS r
        ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);

-- ======================
-- DQL Case Study Questions
-- =======================
-- Case Study 1: Customer Behavior Analysis
-- A marketing team wants to identify loyal customers to send special discount offers.
/*
1. Write a query to find customers who rented more than 20 movies and spent more than $100 in total.
Return their full name, email, total rentals, and total amount paid.
Sort the results by the total amount spent, highest first.
*/

SELECT c.customer_id,
       c.first_name || ' ' || c.last_name AS "Full Name",
	   c.email,
       COUNT(r.rental_id) AS "Total Rental",
	   SUM(p.amount) AS "Total Payment"
FROM customer c
JOIN rental r 
	ON c.customer_id = r.customer_id
JOIN payment p
	ON r.rental_id = p.rental_id
GROUP BY 
	c.customer_id, 
	c.first_name || ' ' || c.last_name,
	email
HAVING
	COUNT(r.rental_id) > 20
	AND
	SUM(p.amount) > 100
ORDER BY SUM(p.amount) DESC;

-- =======================
-- Case Study 2: Film Performance Review
-- =======================
-- The store manager wants to know which movies are underperforming and might be removed from inventory.
/*
1. Find all films that have been rented fewer than 5 times.
Return the film title, rental count, and average rental rate for each.
Sort the result by rental count, lowest first, and limit to 20 films.
*/

SELECT 
	f.film_id,
	f.title,
	COUNT(r.rental_id) AS "Total Rental",
	ROUND(AVG(f.rental_rate),2) AS "Average_Rate"
FROM film AS f
LEFT JOIN inventory AS i
	ON f.film_id = i.film_id
LEFT JOIN rental AS r
	ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
HAVING COUNT(r.rental_id) < 5
ORDER BY COUNT(r.rental_id) 
LIMIT 20;











