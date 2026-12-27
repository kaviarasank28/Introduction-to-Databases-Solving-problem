-- 1.Create astudenttable to store name, age and score of students.

CREATE TABLE stu(
  name VARCHAR(200),
  age int,
  score int
);

-- 2.In a typical e-commerce application, we need to store the following customer details. Create acustomertable to store the data.

CREATE TABLE customer(
  customer_id INTEGER,
  first_name VARCHAR(200),
  last_name VARCHAR(200),
  address TEXT,
  date_of_birth DATE,
  phone_number INTEGER
);


-- 3.We need to store the details of orders in an e-commerce application. Create anorder_detailstable to store the following details.

CREATE TABLE order_details(
  order_id integer,
  customer_id integer,
  order_datetime datetime,
  shipped_datetime datetime,
  total_amount float
);


  