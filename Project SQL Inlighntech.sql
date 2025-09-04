##Importing Tables to Database  

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

create table album3(
    album_id INT PRIMARY KEY,
    title VARCHAR(100),
    Artist_id int(5));

LOAD DATA LOCAL INFILE '/Users/monikavurigity/Downloads/album2.csv'
INTO TABLE album3
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from album3;

create table artist(
    artist_id INT PRIMARY KEY,
    a_name VARCHAR(300));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/artist.csv'
INTO TABLE artist
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from artist;

create table playlist(
    playlist_id INT PRIMARY KEY,
    p_name VARCHAR(100));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/playlist.csv'
INTO TABLE playlist
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from playlist;

create table playlist_track(
    playlist_id INT,
    track_id int);
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/playlist_track.csv'
INTO TABLE playlist_track
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;    
 
select * from playlist_track; 

create table media_type(
    media_type_id INT PRIMARY KEY,
    m_name VARCHAR(100));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/media_type.csv'
INTO TABLE media_type
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;    

select * from media_type;

create table genre(
    genre_id INT PRIMARY KEY,
    g_name VARCHAR(100));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/genre.csv'
INTO TABLE genre
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;    

select * from genre;

create table invoice_line(
    invoice_line_id INT PRIMARY KEY,
    invoice_id int(10),
    track_id int(10),
    unit_price float(10),
    quantity int(10));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/invoice_line.csv'
INTO TABLE invoice_line
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;    

select * from invoice_line;

create table track(
    track_id INT PRIMARY KEY,
    t_name varchar(50),
    album_id int(5),
    media_type_id int,
    genre_id int,
    composer varchar(20),
    milliseconds int, 
    bytes int,
    unit_price float(20));
  
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/track.csv'
INTO TABLE track
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from track;
select * from employee;

create table customer(
    customer_id int, 
    first_name varchar(20),
    last_name varchar(20),
    company varchar(200), 
    address varchar(400),
    city varchar(20),
    state varchar(20),
    country varchar(20),
    postal_code int,
    phone varchar(30),
    fax varchar(40),
    email varchar(200),
    support_rep_id int);

LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/customer.csv'
INTO TABLE customer
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from customer;

create table invoice(
    invoice_id int,
    customer_id int, 
    invoice_date date,
    billing_address varchar(200),
    billing_city varchar(100),
    billing_state varchar(100),
    billing_country varchar(100), 
    billing_postal_code varchar(30),
    total float(30));
    
LOAD DATA LOCAL INFILE '/Users/monikavurigity/Desktop/DA/SQL/invoice.csv'
INTO TABLE invoice
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;    

select * from invoice;

## initiation of primary and foreign keys 
ALTER TABLE employee
ADD PRIMARY KEY (employee_id);
    
ALTER TABLE customer
ADD PRIMARY KEY (customer_id);

ALTER TABLE customer
ADD CONSTRAINT fk_employee
FOREIGN KEY (support_rep_id) REFERENCES employee(employee_id);

ALTER TABLE invoice
ADD PRIMARY KEY (invoice_id);

ALTER TABLE invoice
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id) REFERENCES customer(customer_id);

ALTER TABLE invoice_line
ADD PRIMARY KEY (invoice_line_id);

ALTER TABLE invoice_line
ADD CONSTRAINT fk_invoice
FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id);

ALTER TABLE playlist
ADD PRIMARY KEY (playlist_id);

ALTER TABLE playlist_track
ADD CONSTRAINT fk_playlistid
FOREIGN KEY (playlist_id) REFERENCES playlist(playlist_id);

ALTER TABLE track
ADD PRIMARY KEY (track_id);

ALTER TABLE playlist_track
ADD CONSTRAINT fk_trackid
FOREIGN KEY (track_id) REFERENCES track(track_id);

ALTER TABLE invoice_line
ADD CONSTRAINT fk_trackidd
FOREIGN KEY (track_id) REFERENCES track(track_id);

ALTER TABLE album3
ADD CONSTRAINT fk_artistidd
FOREIGN KEY (Artist_id) REFERENCES artist(artist_id);

ALTER TABLE track
ADD CONSTRAINT fk_albumid
FOREIGN KEY (album_id) REFERENCES album3(album_id);

ALTER TABLE track
ADD CONSTRAINT fk_mediatypeid
FOREIGN KEY (media_type_id) REFERENCES media_type(media_type_id);

ALTER TABLE track
ADD CONSTRAINT fk_genre
FOREIGN KEY (genre_id) REFERENCES genre(genre_id);

## Query 1: Find the most senior employee based on job title.
SELECT * 
FROM employee 
ORDER BY levels DESC LIMIT 1;

##Query 2:Determine which countries have the most invoices.
SELECT billing_country, COUNT(*) AS invoice_count
FROM invoice
GROUP BY billing_country 
order by billing_country desc;


### Query 3:Identify the top 3 invoice totals.
SELECT * 
FROM invoice 
ORDER BY total DESC limit 3;

## Query 4: Find the city with the highest total invoice amount to determine the best location for a promotional event.
SELECT billing_city, SUM(total) AS Total_invoice_sale
FROM invoice
GROUP BY billing_city
order by Total_invoice_sale desc limit 1;

## Query 5: Identify the customer who has spent the most money.
SELECT invoice.customer_id, customer.first_name,customer.last_name,SUM(invoice.total) AS invoice_total
FROM invoice
INNER JOIN customer ON invoice.customer_id = customer.customer_id
GROUP BY invoice.customer_id
ORDER BY invoice_total DESC limit 1;

## Query 6: Find the email, first name, and last name of customers who listen to Rock music.
SELECT * FROM genre;

SELECT * FROM track WHERE genre_id = "1";

SELECT DISTINCT customer.first_name, customer.last_name, customer.email
FROM customer
INNER JOIN invoice ON customer.customer_id = invoice.customer_id
INNER JOIN invoice_line ON invoice.invoice_id = invoice_line.invoice_id
INNER JOIN track ON invoice_line.track_id = track.track_id
WHERE track.genre_id = 1;

## Query 7: Identify the top 10 rock artists based on track count.
SELECT artist.a_name, COUNT(track.track_id) AS track_count
FROM artist
INNER JOIN album3 ON artist.artist_id = album3.artist_id
INNER JOIN track ON album3.album_id = track.album_id
WHERE track.genre_id = 1
GROUP BY artist.artist_id, artist.a_name
ORDER BY track_count DESC
LIMIT 10;

## Query 8:Find all track names that are longer than the average track length.
SELECT AVG(milliseconds) FROM track;
##393599.2121

SELECT track_id, t_name FROM track WHERE milliseconds >  393599;

## QUERY 9:Calculate how much each customer has spent on each artist.
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    ar.artist_id,
    ar.a_name AS artist_name,
    SUM(il.unit_price * il.quantity) AS total_spent
FROM
    customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    JOIN invoice_line il ON i.invoice_id = il.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN album3 al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY
    c.customer_id,
    ar.artist_id
ORDER BY
    c.customer_id,
    total_spent DESC;
 
## Query 10: Determine the most popular music genre for each country based on purchases.  
    WITH genre_counts AS (
    SELECT
        i.billing_country,
        g.genre_id,
        g.g_name AS genre_name,
        COUNT(*) AS purchase_count
    FROM
        invoice i
        JOIN invoice_line il ON il.invoice_id = i.invoice_id
        JOIN track t ON il.track_id = t.track_id
        JOIN genre g ON t.genre_id = g.genre_id
    GROUP BY
        i.billing_country,
        g.genre_id,
        g.g_name
)
SELECT
    gc.billing_country,
    gc.genre_id,
    gc.genre_name,
    gc.purchase_count
FROM
    genre_counts gc
    JOIN (
        SELECT
            billing_country,
            MAX(purchase_count) AS max_count
        FROM
            genre_counts
        GROUP BY
            billing_country
    ) mc
    ON gc.billing_country = mc.billing_country
    AND gc.purchase_count = mc.max_count
ORDER BY
    gc.billing_country;
    
## Query 10: Identify the top-spending customer for each country. 
WITH cte1 AS 
(SELECT c.first_name,c.customer_id, i.billing_country, sum(i.total) as Spent_total
FROM 
customer c 
join invoice i on i.customer_id = c.customer_id 
group by i.billing_country, c.customer_id,c.first_name)
SELECT ct.first_name, ct.customer_id,ct.billing_country,ct.Spent_total
from cte1 ct
JOIN (SELECT billing_country, max(Spent_total) as max_spent FROM cte1 group by cte1.billing_country) ac
ON ct.billing_country = ac.billing_country 
and ct.Spent_total = ac.max_spent
ORDER BY ac.max_spent desc;











