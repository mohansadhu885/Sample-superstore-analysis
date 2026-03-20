CREATE DATABASE  superstore_analysi;           -- To Create Database & Import CSV dataset to sample_superstore Table.


USE superstore_analysis;

SHOW COLUMNS FROM sample_superstore;

UPDATE sample_superstore
SET ship_date = STR_TO_DATE(ship_date,'%d-%m-%Y')
WHERE ship_date LIKE '__-__-____';

UPDATE sample_superstore
SET ship_date = STR_TO_DATE(ship_date,'%m/%d/%Y')
WHERE ship_date LIKE '%/%';

SHOW CREATE TABLE sample_superstore;

DESCRIBE sample_superstore;                             -- Display table structure to verify column names, data types, and constraints.- Display table structure to verify column names, data types, and constraints.

ALTER TABLE sample_superstore
MODIFY ship_date DATE;

DESCRIBE sample_superstore;                              -- Display table structure to verify column names, data types, and constraints.

SELECT * FROM sample_superstore
WHERE order_date IS NULL
OR ship_date IS NULL;

SELECT order_date,ship_date,
datediff(ship_date,order_date) AS shipping_days FROM sample_superstore
LIMIT 10;

SELECT SUM(sales) AS total_sales FROM sample_superstore;

SELECT SUM(profit) AS total_profit FROM sample_superstore;

SELECT category, sum(sales) AS total_sales FROM sample_superstore GROUP BY category;

SELECT region, sum(profit) AS total_profit FROM sample_superstore GROUP BY region;

SELECT year(order_dae) AS year, sum(sales) AS total_sales FROM sample_superstore
GROUP BY year(order_date) ORDER BY year;

SELECT COUNT(*) AS total_rows FROM sample_superstore;

 

SELECT * FROM sample_superstore LIMIT 10;                  -- Fetch all records LIMIT of 10
SELECT * FROM sample_superstore
 WHERE order_date IS NULL
 OR ship_date IS NULL 
 OR sales IS NULL
 OR profit IS NULL;
 
 SELECT row_id, COUNT(*) FROM sample_superstore GROUP BY row_id HAVING COUNT(*) >1;
 
 SELECT * FROM sample_superstore WHERE quantity <=0;
 
 SELECT * FROM sample_superstore WHERE sales <=0;
 
 SELECT * FROM sample_superstore WHERE discount <0 OR discount > 1;
 
 SELECT order_date, ship_date 
 FROM sample_superstore LIMIT 10;
 
 SELECT * FROM sample_superstore WHERE ship_date < order_date;
 
 SELECT order_date,ship_date FROM sample_superstore LIMIT 10;
 
 DROP TABLE sample_superstore;
 
 USE superstore_analysis;
 
CREATE TABLE sample_superstore (
row_id INT,
order_id VARCHAR(20),
order_date  DATE,
ship_date DATE,
ship_mode VARCHAR(50),
customer_id VARCHAR(20),
customer_name VARCHAR(100),
segment VARCHAR(50),
country VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
postal_code VARCHAR(20),
region VARCHAR(50),
product_id VARCHAR(50),
category VARCHAR(50),
sub_category VARCHAR(50),
product_name VARCHAR(255),
sales DECIMAL(10,2),
quantity INT,
discount DECIMAL(5,2),
profit DECIMAL(10,2)
);

DESCRIBE sample_superstore;

SELECT * FROM sample_superstore LIMIT 10;

SELECT COUNT(*) FROM sample_superstore;

SELECT  @@autocommit;

commit;

SELECT COUNT(*) FROM sample_superstore;                   -- Will give the count of rows

DROP TABLE sample_superstore;                             -- Drops the table sample_superstore

SELECT COUNT(*) FROM sample_superstore;                    -- Will give the count of rows

CREATE TABLE superstore_backup
 AS SELECT * FROM sample_superstore;                         -- Crating backup table to avoid dataloss

DESC sample_superstore;

ALTER TABLE sample_superstore
ADD clean_order_date DATE,
ADD clean_ship_date DATE;                                   -- Modify column data types for proper storage and analysis


SELECT * FROM sample_superstore LIMIT 10;                   -- Fetch the records limit of 10

ALTER TABLE sample_superstore
RENAME COLUMN `Row ID` TO row_id;                            -- Rename columns to remove spaces and standardize naming (snake_case format)

ALTER TABLE sample_superstore
CHANGE `Order Date`  order_date VARCHAR(50);                 -- Rename columns to remove spaces and standardize naming (snake_case format)

ALTER TABLE sample_superstore
CHANGE `Order ID` order_id VARCHAR(50);                      -- Rename columns to remove spaces and standardize naming (snake_case format)

ALTER TABLE sample_superstore
MODIFY order_date DATE;                                        -- Modify column data types for proper storage and analysis


ALTER TABLE sample_superstore
RENAME COLUMN `Ship Date` TO ship_date;                        -- Rename columns to remove spaces and standardize naming (snake_case format)      

ALTER TABLE sample_superstore
RENAME COLUMN `Ship Mode` TO ship_mode, 
RENAME COLUMN `Customer ID` TO customer_id,
RENAME COLUMN `Customer Name` TO customer_name,
RENAME COLUMN Segment TO segment,
RENAME COLUMN Country TO country,
RENAME COLUMN City TO city,
RENAME COLUMN State TO state,
RENAME COLUMN `Postal Code` TO postal_code,
RENAME COLUMN Region TO region,
RENAME COLUMN `Product ID` TO product_id,
RENAME COLUMN Category TO category,
RENAME COLUMN `Sub-Category` TO sub_category,
RENAME COLUMN `Product Name` TO product_name,
RENAME COLUMN Sales TO sales,
RENAME COLUMN Quantity TO quantity,
RENAME COLUMN Discount TO discount,
RENAME COLUMN Profit TO profit;                             -- Rename columns to remove spaces and standardize naming (snake_case format)

SET SQL_SAFE_UPDATES = 0;

UPDATE sample_superstore
SET clean_order_date =
CASE
WHEN order_date LIKE '%/%' THEN str_to_date(order_date, '%m/%d/%Y')
WHEN order_date LIKE '%-%' THEN str_to_date(order_date, '%d-%m-%Y')
END;                                                               -- Convert order_date from multiple string formats to proper DATE format

UPDATE sample_superstore
SET clean_ship_date = 
CASE 
WHEN ship_date LIKE '%/%' THEN STR_TO_DATE(ship_date, '%m-%d-%Y')
WHEN ship_date LIKE '%-%' THEN STR_TO_DATE(ship_date, '%d-%m-%Y')
END;                                                               -- Convert order_date from multiple string formats to proper DATE format

SELECT * FROM sample_superstore;              -- Fetch all the records

SELECT order_date, clean_order_date FROM sample_superstore LIMIT 20; 

SELECT * FROM sample_superstore WHERE clean_order_date IS NULL;  -- Checking null values

UPDATE sample_superstore
SET
customer_name = TRIM(customer_name),
product_name = TRIM(product_name),
city = TRIM(city),
state = TRIM(state);                 -- Removing extra spaces from text columns

UPDATE sample_superstore
SET clean_order_date = 
CASE
WHEN order_date LIKE '%/%' THEN str_to_date('Order Date','%m/%d/%Y')
WHEN order_date LIKE '%-%' THEN str_to_date('Order Date', '%d-%m-%Y')
END;                                                                   -- Convert order_date from multiple string formats to proper DATE format

DELETE FROM sample_superstore
WHERE row_id NOT IN (
SELECT * FROM (
SELECT MIN(row_id)FROM sample_superstore
GROUP BY order_id, product_id) AS temp
);                                                        -- Removing Duplicare records from table

ALTER TABLE sample_superstore
DROP COLUMN order_date,
DROP COLUMN ship_date;                                   -- Modify column data types for proper storage and analysis


ALTER TABLE sample_superstore
CHANGE clean_order_date  order_date DATE,
CHANGE clean_ship_date  ship_date DATE;                     -- Modify column data types for proper storage and analysis


ALTER TABLE sample_superstore
ADD order_year INT,
ADD order_month INT;                                         -- Modify column data types for proper storage and analysis


UPDATE sample_superstore
SET
order_year = year(order_date),
order_month = month(order_date);                    -- Creating new columns

SELECT * FROM sample_superstore LIMIT 10;          -- Fetch the records from the table with limit of 10

SELECT * FROM sample_superstore;                   -- Fetch all the records


