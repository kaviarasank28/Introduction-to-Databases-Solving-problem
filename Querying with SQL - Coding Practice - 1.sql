/*1Get all the details of products that belong to "Clothing" category and price less than 700.*/

SELECT
  *
FROM
  dummy.product
WHERE
  category = "Clothing"
  AND price < 700;
  
/*2.Get all the details of products that belong to "Denim" brand with rating greater than 4.*/
  
SELECT
*
FROM
  dummy.product
WHERE
  brand = "Denim"
  AND rating > 4;
  
/*3.Get all the best-rated products with price less than or equal to 1000.
Note: Assume that the products with rating greater than 4.0 as best rated products.*/

SELECT
  *
FROM
  dummy.product
WHERE
  price <= 1000
  AND rating > 4;
  
  /*4.Get all the products that satisfy all the given conditions

rating is above 3.6 and
price is less than 1000 and
belongs to "Puma" brand*/

SELECT
  *
FROM
  dummy.product
WHERE
  rating > 3.6
  AND price < 1000
  AND brand = "Puma";
  
  /*5.Get all the products that belong to any of the following brands.
Puma
Denim
Nike */

SELECT
  *
FROM
  dummy.product
WHERE
  brand IN ("Puma", "Denim", "Nike");
  
  /*6.Get all the details of products that follow any of the below conditions

brand is "Redmi" with a rating greater than 4
products that belong to the "OnePlus" brand.*/

SELECT
  *
FROM
  dummy.product
WHERE
  (
    brand = "Redmi"
    AND rating > 4
  )
  OR brand = "OnePlus";
  
  /*7.Get all the shirts available in any of the following brands, excluding the black color shirts.
Puma
Nike
Levi's
Note: 
You can assume that:
1. Products containing “Shirt” in the name are considered as shirts.
2. Black color shirts contain "Black" in their names.*/

  SELECT
  *
FROM
  dummy.product
WHERE
  (
    brand = "Puma"
    OR brand = "Nike"
    OR brand = "Levi's"
  )
  AND(
    name LIKE "%Shirt%"
    AND name NOT LIKE "%Black%"
  );