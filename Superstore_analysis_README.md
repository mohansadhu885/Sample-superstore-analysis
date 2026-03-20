### Superstore Sales \& Profit Analysis (End-to-End Project)





#### Business Problem:



**A leading retail superstore aims to improve its overall profitability and sales performance.**

**The management wants to leverage data analytics to identify key business drivers and areas of concern.**



Specifically, the business seeks to answer:



* Which products and sub-categories generate high profit and which result in losses?



* Which regions and states perform best in terms of sales and profitability?



* Which segments contribute the most to revenue?



* What is the impact of discounts on profit margins?



* What sales trends can be observed over time?



&#x20;**The objective is to use data-driven insights to:**



* Focus on high-performing products and regions



* Reduce losses from underperforming categories



* Improve overall business decision-making







##### &#x20;Project Overview:



This project demonstrates an end-to-end data analysis workflow:



* Data Cleaning using MySQL



* Data Visualization using Tableau Public



The goal is to analyze sales, profit, and regional performance to generate actionable business insights.



###### 

###### &#x20;Tools Used:



MySQL → Data Cleaning \& Transformation



Tableau Public → Data Visualization \& Dashboard



CSV → Data Transfer











**Database Setup \& Data Preprocessing (MySQL)**



Created a dedicated database:



CREATE DATABASE superstore\_analysis;



USE superstore\_analysis;



&#x20;**Data Import**



&#x20;Import CSV into MySQL

Create Table

CREATE TABLE sample\_superstore (

&#x20;   row\_id INT,

&#x20;   order\_id VARCHAR(20),

&#x20;   order\_date VARCHAR(20),

&#x20;   ship\_date VARCHAR(20),

&#x20;   ship\_mode VARCHAR(50),

&#x20;   customer\_id VARCHAR(20),

&#x20;   customer\_name VARCHAR(100),

&#x20;   segment VARCHAR(50),

&#x20;   country VARCHAR(50),

&#x20;   city VARCHAR(50),

&#x20;   state VARCHAR(50),

&#x20;   postal\_code VARCHAR(20),

&#x20;   region VARCHAR(20),

&#x20;   product\_id VARCHAR(20),

&#x20;   category VARCHAR(50),

&#x20;   sub\_category VARCHAR(50),

&#x20;   product\_name VARCHAR(255),

&#x20;   sales DOUBLE,

&#x20;   quantity INT,

&#x20;   discount DOUBLE,

&#x20;   profit DOUBLE

);



**Import CSV**



Use Table Data Import Wizard in MySQL Workbench



Imported the raw CSV dataset into a table named:



sample\_superstore





&#x20;**Data Cleaning**



* &#x20;View Data

SELECT \* FROM sample\_superstore;



* Convert Date Format

UPDATE sample\_superstore

SET order\_date = STR\_TO\_DATE(order\_date, '%d-%m-%Y'),

&#x20;   ship\_date = STR\_TO\_DATE(ship\_date, '%d-%m-%Y');



* &#x20;Change Data Types

ALTER TABLE sample\_superstore

MODIFY order\_date DATE,

MODIFY ship\_date DATE;



* &#x20;Check Null Values

SELECT \*

FROM sample\_superstore

WHERE sales IS NULL OR profit IS NULL;



* Remove Duplicates (if any)

SELECT row\_id, COUNT(\*)

FROM sample\_superstore

GROUP BY row\_id

HAVING COUNT(\*) > 1;





&#x20;**Column Standardization**



Renamed columns to remove spaces and improve consistency



Example:



Order Date → order\_date



👉 This ensures compatibility with SQL queries and avoids errors.





&#x20;**Data Type Formatting**



Converted columns into appropriate data types:



Dates → DATE



Sales, Profit, Discount → DECIMAL



Quantity → INT



Categorical fields → VARCHAR





**Date Format Correction**



Standardized inconsistent date formats using STR\_TO\_DATE:



UPDATE sample\_superstore

SET order\_date = STR\_TO\_DATE(order\_date, '%d-%m-%Y'),

&#x20;   ship\_date = STR\_TO\_DATE(ship\_date, '%d-%m-%Y');





**Converted columns to proper DATE type:**



ALTER TABLE sample\_superstore

MODIFY order\_date DATE,

MODIFY ship\_date DATE;





&#x20;**Data Cleaning \& Validation**



* Checked for null values and handled missing data



* Verified and removed duplicate records (if any)



* Ensured all columns have correct data types



* Validated data consistency after transformations





&#x20;**Feature Engineering**



Created additional columns for time-based analysis:



* &#x20;Add Year Column

&#x20;   ALTER TABLE sample\_superstore

&#x20;    ADD order\_year INT;



&#x20;    UPDATE sample\_superstore

&#x20;    SET order\_year = YEAR(order\_date);



* Add Month Column

&#x20;  ALTER TABLE sample\_superstore

&#x20;  ADD order\_month INT;



&#x20;  UPDATE sample\_superstore

&#x20;  SET order\_month = MONTH(order\_date);



* ALTER TABLE sample\_superstore

&#x20;  ADD order\_year INT,

&#x20;  ADD order\_month INT;

&#x20;

&#x20;  UPDATE sample\_superstore

&#x20;  SET order\_year = YEAR(order\_date),

&#x20;  order\_month = MONTH(order\_date);





&#x20;



&#x20;**Final Output**



Export Clean Data



SELECT \* FROM sample\_superstore;



Exported the cleaned and processed dataset as CSV



Export result → Save as CSV UTF-8



Used this dataset for visualization in Tableau Public





#### **Visualization in Tableau Public:**



* Load Data in Tableau Public



* Open Tableau Public



* Click Text File



* Load CSV





&#x20;**Verify Data Types**



Column	Type

order\_date -  Date

sales	   - Number

profit	   -  Number

category   - String





&#x20;**Create Visualizations**



🔹 1. Sales by Region (Bar Chart)



Region → Columns



Sales → Rows



🔹 2. Profit by Sub-Category



Sub-Category → Rows



Profit → Columns



Color → Profit



🔹 3. Monthly Sales Trend (Line Chart)



Order Date → Columns (Month)



Sales → Rows



🔹 4. Sales by Category



Category → Columns



Sales → Rows



🔹 5. Discount vs Profit (Scatter Plot)



Discount → Columns



Profit → Rows



🔹 6. Map Visualization



State → Map



Sales → Color



🔹 7. Sales by Segment (Donut chart)





&#x20;**KPI Metrics**



Create separate sheets:



Total Sales → SUM(Sales)



Total Profit → SUM(Profit)



Total Quantity → SUM(Quantity)



Profit Ratio →  SUM(Profit) / SUM(Sales)





&#x20;**Dashboard Building**



Layout Structure



Top:



KPI Cards (Sales, Profit, Quantity)





Middle:



Sales by Region



Map



Segment-Wise Sales





Bottom:



Monthly Trend



Profit by Sub-Category







&#x20;**Add Filters**



Region



Category



Segment



👉 Apply to all worksheets







&#x20; **Key Insights**



• Sales: $2.27M with 12.44% profit margin.



• Top Region: West | Lowest: South.



• Top Segment: Consumer (\~50% sales).



•  Loss-Making Products: Tables, Bookcases.



•  Geography: Some states show losses.





&#x20;**Conclusion**



This project demonstrates:



* Cleaned and transformed data using MySQL



* Standardized date formats and corrected data types



* Built interactive dashboard using Tableau Public



* Analyzed sales, profit, and regional performance



* Identified loss-making products and discount impact



* Generated insights for better business decisions

