-- Creating tables
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE events (
  id SERIAL PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  location VARCHAR(150) NOT NULL,
  price INTEGER NOT NULL
);
CREATE TABLE bookings(
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  event_id INTEGER NOT NULL,
  booking_date DATE NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (event_id) REFERENCES events(id)
)

-- Inserting data
INSERT INTO users (name, email) VALUES
('Amit','amit@gmail.com'),
('Riya','riya@gmail.com'),
('Kunal','kunal@gmail.com'),
('Sneha','sneha@gmail.com');

INSERT INTO events (title, location, price) VALUES
('Music Concert','Delhi',2000),
('Tech Conference','Bangalore',3000),
('Startup Meetup','Mumbai',1000);

INSERT INTO bookings (user_id, event_id, booking_date) VALUES
(1,1,'2025-01-10'),
(1,2,'2025-01-12'),
(2,1,'2025-01-11'),
(3,3,'2025-01-15');


-- Assignment query 1
SELECT * FROM users;
-- Assignment query 2
SELECT * FROM events WHERE location = 'Delhi';
-- Assignment query 3
SELECT bookings.id AS booking_id, events.title AS event_title ,bookings.booking_date FROM bookings JOIN users ON bookings.user_id = users.id 
JOIN events ON bookings.event_id = events.id WHERE users.name = 'Amit';
-- Assignment query 4
SELECT users.name from users LEFT JOIN bookings ON bookings.user_id = users.id WHERE bookings.id IS NULL;
-- Assignment query 5
SELECT events.title, COUNT(bookings.event_id) as total_bookings FROM events JOIN
  bookings ON bookings.event_id = events.id GROUP BY bookings.event_id, events.title ;
-- Assignment query 6
SELECT users.name FROM users JOIN bookings ON bookings.user_id = users.id JOIN events ON
events.id = bookings.event_id WHERE events.price > 1500 GROUP BY users.name;
-- Assginment query 7
SELECT users.name AS user_name, events.title AS event_title, bookings.booking_date FROM users JOIN bookings ON
bookings.user_id = users.id JOIN events ON events.id = bookings.event_id; 