create database bookmyshow;
use bookmyshow;


CREATE TABLE venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100) NOT NULL,
    venue_type VARCHAR(30) NOT NULL,
    city VARCHAR(50) NOT NULL,
    area VARCHAR(50) NOT NULL,
    total_capacity INT NOT NULL,
    screens_or_halls INT NOT NULL
);
select * from venues;

CREATE TABLE events (
    event_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    category VARCHAR(20) NOT NULL,
    language VARCHAR(20),
    genre VARCHAR(30),
    duration_mins INT,
    release_or_start_date DATE,
    critic_rating DECIMAL(2,1)
);
 select * from events;
 
 CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    area VARCHAR(50),
    signup_date DATE,
    membership_tier VARCHAR(20),
    preferred_category VARCHAR(20)
);
select * from customers;

CREATE TABLE shows (
    show_id INT PRIMARY KEY,
    event_id INT NOT NULL,
    venue_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    base_price DECIMAL(8,2) NOT NULL,
    capacity INT NOT NULL,
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    FOREIGN KEY (venue_id) REFERENCES venues(venue_id)
);

select * from shows;

CREATE TABLE bookings (
    booking_id        INT PRIMARY KEY,
    customer_id       INT NOT NULL,
    show_id           INT NOT NULL,
    booking_datetime  DATETIME NOT NULL,
    seats_booked      INT NOT NULL,
    total_amount      DECIMAL(10,2) NOT NULL,
    payment_mode      VARCHAR(20) NOT NULL,
    booking_status    VARCHAR(15) NOT NULL
);
select * from bookings;

CREATE TABLE ratings (
    rating_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    event_id INT NOT NULL,
    rating INT NOT NULL,
    review_date DATE,
    CHECK (rating BETWEEN 1 AND 5)
);

select * from ratings;

select count(*) from bookings;
select count(*) from customers;
select count(*) from events;
select count(*) from venues;
select count(*) from ratings;
select count(*) from shows;

-- 1.List all venues located in Mumbai or Bengaluru, ordered by total_capacity descending.
select venue_name,venue_type,city,total_capacity 
from bookmyshow.venues
where city in('Mumbai','Bengaluru')
order by total_capacity desc;

-- 2.Count how many events fall under each category (Movies/Plays/Sports/Events/Activities)
select category,count(*) as event_count
 from bookmyshow.events
 group by category
 order by event_count desc;
 
-- 3.What is the average base_price per category?
select e.category,round(avg(s.base_price)) as avg_base_price
from bookmyshow.events e join shows s
on e.event_id=s.event_id
group by e.category
order by avg_base_price desc;

-- 4.How many distinct cities does the platform operate in, and how many venues are in each?
select city,count(distinct(venue_name)) as venue_count
from bookmyshow.venues
group by city
order by venue_count;

-- 5.Which venue has hosted the most distinct events?
select v.venue_name,count(distinct(s.event_id)) as event_count
from bookmyshow.venues v join shows s
on v.venue_id=s.venue_id
group by  v.venue_name
order by event_count desc;

-- 6.Compute a running total of daily revenue across the full date range.

SELECT booking_date, daily_revenue,
SUM(daily_revenue) OVER (ORDER BY booking_date) AS running_total
FROM (
SELECT DATE(booking_datetime) AS booking_date, ROUND(SUM(total_amount),2) AS daily_revenue
FROM bookmyshow.bookings
WHERE booking_status = 'Booked'
GROUP BY DATE(booking_datetime)
) t
ORDER BY booking_date;

-- 7.Month-over-month revenue growth % (use LAG() over monthly aggregates).

SELECT month, revenue,
ROUND(100.0*(revenue - LAG(revenue) OVER (ORDER BY month))
/ LAG(revenue) OVER (ORDER BY month), 2) AS mom_pct
FROM (
SELECT DATE_FORMAT(booking_datetime, '%Y-%m') AS month, SUM(total_amount) AS revenue
FROM bookmyshow.bookings
WHERE booking_status = 'Booked'
GROUP BY month
) t
ORDER BY month;

-- 8.For each customer, find their most recent booking.

SELECT customer_id, booking_id, booking_datetime
FROM (
SELECT customer_id, booking_id, booking_datetime,
ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY booking_datetime DESC) AS rn
FROM bookmyshow.bookings
) t
WHERE rn = 1;

-- 9.Assign customers into 10 spend deciles using NTILE(10) and report average spend per decile.
SELECT decile, ROUND(AVG(spend),2) AS avg_spend
FROM (
SELECT customer_id, SUM(total_amount) AS spend,
NTILE(10) OVER (ORDER BY SUM(total_amount) DESC) AS decile
FROM bookmyshow.bookings
WHERE booking_status = 'Booked'
GROUP BY customer_id
) t
GROUP BY decile
ORDER BY decile;

-- 10.RFM: compute Recency, Frequency, Monetary per customer, score 1-5 each, and combine into a
-- segment label.

WITH rfm AS (
SELECT customer_id,
DATEDIFF((SELECT MAX(booking_datetime) FROM bookings), MAX(booking_datetime)) AS recency,
COUNT(*) AS frequency,
SUM(total_amount) AS monetary
FROM bookmyshow.bookings
WHERE booking_status = 'Booked'
GROUP BY customer_id
),
scored AS (
SELECT *,
NTILE(5) OVER (ORDER BY recency ASC) AS r_score,
NTILE(5) OVER (ORDER BY frequency DESC) AS f_score,
NTILE(5) OVER (ORDER BY monetary DESC) AS m_score
FROM rfm
)
SELECT customer_id, recency, frequency, monetary, r_score, f_score, m_score,
CASE WHEN r_score<=2 AND f_score<=2 AND m_score<=2 THEN 'Champions'
WHEN m_score<=2 THEN 'Big Spenders'
WHEN r_score>=4 THEN 'At Risk'
ELSE 'Regular' END AS segment
FROM scored;

-- 11.Cancellation rate by payment_mode.
SELECT payment_mode,
ROUND(100.0*SUM(CASE WHEN booking_status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*),2) AS
cancel_rate_pct
FROM bookmyshow.bookings
GROUP BY payment_mode
ORDER BY cancel_rate_pct DESC;