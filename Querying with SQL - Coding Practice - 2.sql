/*
"CREATE TABLE store.shopes (
  name	VARCHAR(250),	
  category	VARCHAR(250),
  price	INT	,
  brand	VARCHAR(250),
  rating	FLOAT
); "
*/

/* 
" INSERT INTO store.shopes (name,category,price,brand,rating)
VALUES
("Blue Shirt","Clothing",750,"Denim",	3.8),
("Blue Jeans","Clothing",	800	,"Puma",	3.6),
("Black Jeans","	Clothing",	750,"	Denim",	4.5),
("Blue Shirt",	"Clothing",	1000	,"Puma",	4.3),
("Chocolate Cake"	,"Food"	,25	,"Britannia"	,3.7),
("Strawberry Cake",	"Food",	60,	"Cadbury",	4.1),
("Chocolate Cake",	"Food",	60	,"Cadbury",	2.5),
("Strawberry Cake",	"Food"	,10,	"Britannia",	4.6),
("Smart Watch",	"Gadgets",	17000,	"Apple",	4.9),
("Smart Cam	","Gadgets",	2600,	"Realme",	4.7),
("Smart TV	","Gadgets",	40000,	"Sony",	4),
("Bourbon Small",	"Food",	10,	"Britannia",	3.9),
("Bourbon Special","	Food"	,15,"	Britannia",	4.6),
("Bourbon With Extra Cookies",	"Food",	30,	"Britannia"	,4.4),
("White Shirt	","Clothing"	,700,	"Denim"	,4.3),
("Black Shirt",	"Clothing",	600,"	Puma",	4.8),
("Black T-Shirt",	"Clothing",	600,	"Roadster",	4.2),
("White T-Shirt",	"Clothing",	700	,"Levi's",	4),
("Blue T-Shirt",	"Clothing",	600,"Nike",	4.7),
("Realme Smart Band",	"Gadgets",	3000,	"Realme",	4.6),
("Raw Cashew	","Food"	,370,"	Absa",	3.9),
("Cashew Nuts",	"Food",	550,	"Upcrop",	4.3),
("Chocolate Cashew","Food",670,	"Urban Platter",3.5);
"
*/

/*Querying*/

/* 1.Get all the products from "Roadster", "Levi's" or "Puma" brands.

Note:  Output must contain rows in the ascending order of price of the product. If two products are of same price, then sort by name in the alphabetical order.
*/

SELECT
  *
FROM
  store.shopes
WHERE
  brand IN ("Roadster", "Levi's", "Puma")
ORDER BY
  price ASC,
  name ASC;
  
  /*2.Get all the products that are in the price range of 750 to 1000.

Note: 

Include the products with price 750 and 1000 as well.
Output must contain rows in the ascending order ofpriceof the product. If two products are of same price, then sort bynamein the alphabetical order.
*/

SELECT
  *
FROM
  store.shopes
WHERE
  price BETWEEN 750
  AND 1000
ORDER BY
  price ASC,
  name ASC;
  
  /*3.User wants to purchase clothes that have high-rating and low-cost.
Get the products from the "Clothing" category as per the user requirements, i.e.,

Keep highly-rated products at the top
Sort the price from low to high */

SELECT
  *
FROM
  store.shopes
WHERE
  category = "Clothing"
ORDER BY
  rating DESC,
  price ASC;
  
  /*4.List all the distinct brands available.

Note: Output must contain rows in the alphabetical order of name of the brand.*/

SELECT
  DISTINCT brand
FROM
  store.shopes
ORDER BY
  brand ASC;
  
  /*5 User has checked first 10 products keeping highly-rated products at the top. Help the user check the details of next 10 products.

Note: If two products have the same rating, then sort bynamein the alphabetical order.*/

SELECT
  *
FROM
  store.shopes
ORDER BY
  rating DESC,
  name ASC
LIMIT
  10 OFFSET 10;
  
  /*6.Get all the details of the products from producttable whose

brand is Puma or Denim and
rating greater than 4
Get products with lowest price first */

SELECT
  *
FROM
  store.shopes
WHERE
  brand IN("Puma", "Denim")
  AND rating > 4
ORDER BY
  price ASC
LIMIT
  4;