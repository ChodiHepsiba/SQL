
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

--LEFT JOIN--
SELECT m.movie_id,title,booking_id,customer_name
FROM movies as m
LEFT JOIN bookings as b
ON b.movie_id=m.movie_id
ORDER BY movie_id;

--RIGHT JOIN--
SELECT b.movie_id,booking_id,customer_name,m.title
FROM MOVIES AS m
RIGHT JOIN bookings AS b
ON b.movie_id=m.movie_id
ORDER BY movie_id;

--B INNER JOIN M--
SELECT m.movie_id,title,booking_id,customer_name
FROM movies as m
INNER JOIN bookings as b
ON m.movie_id=b.movie_id
ORDER BY m.movie_id=b.movie_id;
--M INNER JOIN B--
SELECT b.movie_id,title,booking_id,customer_name
FROM bookings as b
INNER JOIN movies as m
ON b.movies_id=m.movies_id
ORDER BY movie_id;

--