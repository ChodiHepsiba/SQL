
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title TEXT
);


CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    movie_id INT,
    customer_name TEXT
);


INSERT INTO movies (movie_id, title)
VALUES
(1, 'The Great Escape'),
(2, 'Lost in Time'),
(3, 'Final Horizon'),
(4, 'Hidden Secrets'),
(5, 'Midnight Run');



INSERT INTO bookings (booking_id, movie_id, customer_name)
VALUES
(501, 1, 'Paddy'),
(502, 1, 'Maddy'),
(503, 2, 'Sharma'),
(504, 4, 'Harris');

SELECT * 
FROM movies;

SELECT * 
FROM bookings;

1--M--INNER JOIN--B--
SELECT m.movie_id,m.title,b.booking_id,b.customer_name
FROM movies as m
INNER JOIN bookings as b
ON m.movie_id=b.movie_id;

--B--INNER JOIN--M--
SELECT b.movie_id,b.booking_id,b.customer_name,m.title
FROM bookings AS b
INNER JOIN movies AS m
ON b.movie_id=m.movie_id;

2--M--LEFT JOIN--B--
SELECT m.movie_id, m.title,b.booking_id,b.customer_name
FROM movies as m
LEFT JOIN bookings as b
ON m.movie_id=b.movie_id;

--B--LEFT JOIN--M--
SELECT b.movie_id,b.booking_id,b.customer_name,m.title
FROM bookings as b
LEFT JOIN movies as m
ON b.movie_id=m.movie_id;

--3--M--RIGHT JOIN--B--
SELECT m.movie_id,m.title,b.booking_id,b.customer_name
FROM movies as m
RIGHT JOIN bookings as b
ON m.movie_id=b.movie_id;

--B--RIGHT JOIN--M--
SELECT b.movie_id,b.booking_id,b.customer_name,m.title
FROM bookings as b
RIGHT JOIN movies as m
ON m.movie_id=b.movie_id;


