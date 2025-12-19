-- Active: 1758518533308@@127.0.0.1@3306@lab3

drop database IF EXISTS exam;
create database exam;
use exam;
drop table if exists Payments;
drop table if exists Tickets;
drop table if exists Attendees;
drop table if exists Events;
drop table if exists Venues;
drop table if exists Organizers;

-- Venues Table
CREATE TABLE Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);
-- Organizers Table

CREATE TABLE Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_number VARCHAR(20)
);
-- Events Table
CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10,2),
    total_seats INT,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);

-- Attendees Table
CREATE TABLE Attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(20)
);
-- Tickets Table

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE,
    status ENUM('Confirmed','Cancelled','Pending'),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id)
);
-- Payments Table

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status ENUM('Success', 'Failed', 'Pending'),
    payment_date DATE,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- curd operation ADD data into all tables
-- venues
INSERT INTO Venues (venue_id, venue_name, location, capacity) VALUES
(1, 'Grand Hall', 'City Center', 300),
(2, 'Art Gallery', 'North Avenue', 120),
(3, 'Tech Park', 'Silicon Street', 350),
(4, 'Central Library', 'Downtown', 220),
(5, 'Expo Ground', 'South Gate', 600),
(6, 'Convention Suite', 'Lake Side', 150),
(7, 'Drama Theater', 'Green Park', 200),
(8, 'Science Arena', 'West Block', 250),
(9, 'City Trade Hall', 'East Plaza', 420),
(10, 'Dance Pavilion', 'Festival Road', 180);
-- Organizers

INSERT INTO Organizers (organizer_id, organizer_name, contact_email, phone_number) VALUES
(1, 'John Event', 'john@email.com', '9001002001'),
(2, 'Mary Curator', 'mary@email.com', '9001002002'),
(3, 'Tech Masters', 'tech@email.com', '9001002003'),
(4, 'Book Lovers', 'books@email.com', '9001002004'),
(5, 'Foodies Org', 'food@email.com', '9001002005'),
(6, 'Comic World', 'comic@email.com', '9001002006'),
(7, 'Theater Team', 'theater@email.com', '9001002007'),
(8, 'Sci Explorers', 'science@email.com', '9001002008'),
(9, 'Trade Unions', 'trade@email.com', '9001002009'),
(10, 'Dance United', 'dance@email.com', '9001002010');
-- Events

INSERT INTO Events (event_id, event_name, event_date, venue_id, organizer_id, ticket_price, total_seats) VALUES
(1, 'Music Fest', '2025-10-10', 1, 1, 500, 200),
(2, 'Art Expo', '2025-10-15', 2, 2, 200, 100),
(3, 'Tech Conference', '2025-10-20', 3, 3, 1000, 300),
(4, 'Book Fair', '2025-09-30', 4, 4, 150, 250),
(5, 'Food Carnival', '2025-11-01', 5, 5, 350, 500),
(6, 'Comic Con', '2025-10-25', 6, 6, 800, 120),
(7, 'Drama Night', '2025-11-05', 7, 7, 450, 180),
(8, 'Science Fair', '2025-11-10', 8, 8, 250, 230),
(9, 'Trade Show', '2025-12-01', 9, 9, 600, 400),
(10, 'Dance Festival', '2025-12-15', 10, 10, 550, 180);
-- Attendees

INSERT INTO Attendees (attendee_id, name, email, phone_number) VALUES
(1, 'Riya Shah', 'riya@email.com', '9002003001'),
(2, 'Arjun Ram', 'arjun@email.com', '9002003002'),
(3, 'Seema Pat', 'seema@email.com', '9002003003'),
(4, 'Raj Kapur', 'raj@email.com', '9002003004'),
(5, 'Julia Roy', 'julia@email.com', '9002003005'),
(6, 'Amit Das', 'amit@email.com', '9002003006'),
(7, 'Neha Menon', 'neha@email.com', '9002003007'),
(8, 'Kapil Grov', 'kapil@email.com', '9002003008'),
(9, 'Zara Ali', 'zara@email.com', '9002003009'),
(10, 'Dev Singh', 'dev@email.com', '9002003010');
-- Tickets

INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status) VALUES
(1, 1, 1, '2025-09-20', 'Confirmed'),
(2, 2, 2, '2025-09-22', 'Pending'),
(3, 3, 3, '2025-09-25', 'Confirmed'),
(4, 4, 4, '2025-09-26', 'Cancelled'),
(5, 5, 5, '2025-09-28', 'Confirmed'),
(6, 6, 6, '2025-09-29', 'Pending'),
(7, 7, 7, '2025-09-30', 'Confirmed'),
(8, 8, 8, '2025-10-01', 'Pending'),
(9, 9, 9, '2025-10-02', 'Confirmed'),
(10, 10, 10, '2025-10-03', 'Confirmed');
-- Payments

INSERT INTO Payments (payment_id, ticket_id, amount_paid, payment_status, payment_date) VALUES
(1, 1, 500, 'Success', '2025-09-21'),
(2, 2, 200, 'Pending', '2025-09-23'),
(3, 3, 1000, 'Success', '2025-09-26'),
(4, 4, 150, 'Failed', '2025-09-27'),
(5, 5, 350, 'Success', '2025-09-29'),
(6, 6, 800, 'Pending', '2025-09-30'),
(7, 7, 450, 'Success', '2025-10-01'),
(8, 8, 250, 'Success', '2025-10-02'),
(9, 9, 600, 'Success', '2025-10-03'),
(10, 10, 550, 'Success', '2025-10-04');


-- Update some records
UPDATE Events SET ticket_price = 550 WHERE event_id = 1;
UPDATE Venues SET location = 'Downtown' WHERE venue_id = 10;
UPDATE Organizers SET contact_email = 'new_email@email.com' WHERE organizer_id = 6;
UPDATE Attendees SET name = 'hanee' WHERE attendee_id = 6;
UPDATE payments SET payment_status = 'success' WHERE payment_id = 4;

UPDATE tickets SET status = 'Confirmed' WHERE ticket_id = 8;

-- delete some records

delete from Payments where payment_id=10;

delete from Tickets where ticket_id=10;

-- select all records to verify
select * from Events;
select * from Venues;           
select * from Organizers;
select * from Attendees;
select * from Tickets;
select * from Payments;


-- Using WHERE clause
-- Get upcoming events happening in a specific city "City Center":


SELECT E.event_name, E.event_date, V.location
FROM Events E
JOIN Venues V ON E.venue_id = V.venue_id
WHERE V.location = 'City Center' AND E.event_date > CURDATE();

-- Using HAVING clause
-- Find events that have revenue (ticket_price * total_seats) greater than 50000:
SELECT E.event_name, (E.ticket_price * E.total_seats) AS revenue
FROM Events E
GROUP BY E.event_id, E.event_name, E.ticket_price, E.total_seats
HAVING revenue > 50000;

-- Using LIMIT clause
-- Get the top 5 highest revenue-generating events:

SELECT E.event_name, (E.ticket_price * E.total_seats) AS revenue
FROM Events E
ORDER BY revenue DESC
LIMIT 5;

--  Using AND
SELECT *
FROM Events
WHERE MONTH(event_date) = 12
  AND total_seats > (total_seats * 0.5);
-- Using OR

SELECT DISTINCT A.attendee_id, A.name, A.email
FROM Attendees A
LEFT JOIN Tickets T ON A.attendee_id = T.attendee_id
LEFT JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE T.ticket_id IS NOT NULL OR P.payment_status = 'Pending';
-- Using NOT

SELECT E.event_name, E.total_seats, COUNT(T.ticket_id) AS booked_seats
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id AND T.status = 'Confirmed'
GROUP BY E.event_id
HAVING booked_seats < E.total_seats;

-- Sort events by date in ascending order.
SELECT * FROM Events
ORDER BY event_date ASC;

-- Count the number of attendees per event.
SELECT 
    E.event_id,
    E.event_name,
    COUNT(T.attendee_id) AS total_attendees
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id
GROUP BY E.event_id, E.event_name;

-- Show the total revenue generated per event.
SELECT 
    E.event_id,
    E.event_name,
    SUM(P.amount_paid) AS total_revenue
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id
LEFT JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE P.payment_status = 'Success'
GROUP BY E.event_id, E.event_name;

--  Calculate the total revenue generated from all events

SELECT 
    SUM(amount_paid) AS total_revenue
FROM Payments
WHERE payment_status = 'Success';

--  Find the event with the highest number of attendees
SELECT 
    E.event_id,
    E.event_name,
    COUNT(T.attendee_id) AS total_attendees
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id
GROUP BY E.event_id, E.event_name;

--  Compute the average ticket price across all events
SELECT 
    AVG(ticket_price) AS average_ticket_price
FROM Events;

-- Prevent Attendees from Booking the Same Event Multiple Times


ALTER TABLE Tickets
ADD CONSTRAINT unique_event_attendeess
UNIQUE (event_id, attendee_id);



--  Link Payments to Tickets with a Valid Foreign Key
drop table payments;
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status ENUM('Success', 'Failed', 'Pending'),
    payment_date DATE,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);


-- INNER JOIN
SELECT 
    E.event_id,
    E.event_name,
    E.event_date,
    V.venue_name,
    V.location,
    V.capacity
FROM Events E
INNER JOIN Venues V
ON E.venue_id = V.venue_id;

-- LEFT JOIN


SELECT 
    A.attendee_id,
    A.name,
    T.ticket_id,
    P.payment_status
FROM Attendees A
LEFT JOIN Tickets T ON A.attendee_id = T.attendee_id
LEFT JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE P.payment_status IS NULL 
   OR P.payment_status <> 'Success';

-- RIGHT JOIN 


SELECT 
    E.event_id,
    E.event_name,
    E.event_date
FROM Events E
RIGHT JOIN Tickets T ON E.event_id = T.event_id
WHERE T.ticket_id IS NULL;

-- FULL JOIN (using UNION of LEFT and RIGHT JOIN)(FULL OUTER JOIN alternative)

SELECT 
    A.attendee_id,
    A.name,
    A.email
FROM Attendees A
LEFT JOIN Tickets T ON A.attendee_id = T.attendee_id
WHERE T.ticket_id IS NULL;
-- Find events that generated revenue above the average ticket sales

SELECT 
    E.event_id,
    E.event_name,
    SUM(P.amount_paid) AS total_revenue
FROM Events E
JOIN Tickets T ON E.event_id = T.event_id
JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE P.payment_status = 'Success'
GROUP BY E.event_id, E.event_name
HAVING SUM(P.amount_paid) > (
    SELECT AVG(event_total) FROM (
        SELECT SUM(P2.amount_paid) AS event_total
        FROM Events E2
        JOIN Tickets T2 ON E2.event_id = T2.event_id
        JOIN Payments P2 ON T2.ticket_id = P2.ticket_id
        WHERE P2.payment_status = 'Success'
        GROUP BY E2.event_id
    ) AS avg_table
);



-- Identify attendees who booked tickets for multiple events
SELECT 
    A.attendee_id,
    A.name,
    COUNT(T.ticket_id) AS total_bookings
FROM Attendees A
JOIN Tickets T ON A.attendee_id = T.attendee_id
GROUP BY A.attendee_id, A.name
HAVING COUNT(T.ticket_id) > 1;

--  Retrieve organizers who have managed more than 3 events
SELECT 
    O.organizer_id,
    O.organizer_name,
    COUNT(E.event_id) AS total_events
FROM Organizers O
JOIN Events E ON O.organizer_id = E.organizer_id
GROUP BY O.organizer_id, O.organizer_name
HAVING COUNT(E.event_id) > 3;

--  Extract the month from event_date to analyze event trends
SELECT 
    event_id,
    event_name,
    MONTH(event_date) AS event_month
FROM Events;

--  Calculate the number of days left for upcoming events
SELECT 
    event_id,
    event_name,
    DATEDIFF(event_date, CURDATE()) AS days_remaining
FROM Events
WHERE event_date > CURDATE();

--  Format payment_date as YYYY-MM-DD HH:MM:SS

SELECT payment_id, ticket_id, DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS formatted_payment_date
FROM Payments;
-- Convert all organizer names to uppercase.
UPDATE Organizers
SET organizer_name = UPPER(organizer_name);
SELECT * FROM Organizers;
-- Remove extra spaces from attendee names using TRIM().

SELECT 
    attendee_id,
    TRIM(name) AS trimmed_name,
    email,
    phone_number
FROM Attendees;

-- For display only 

SELECT 
    attendee_id,
    name,
    COALESCE(email, 'Not Provided') AS email,
    phone_number
FROM Attendees;

--  Rank events based on total revenue generated

SELECT 
    E.event_id,
    E.event_name,
    SUM(P.amount_paid) AS total_revenue,
    RANK() OVER (ORDER BY SUM(P.amount_paid) DESC) AS revenue_rank
FROM Events E
JOIN Tickets T ON E.event_id = T.event_id
JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE P.payment_status = 'Success'
GROUP BY E.event_id, E.event_name
ORDER BY total_revenue DESC;


--  Display the cumulative sum of ticket sales (total revenue)


SELECT 
    E.event_id,
    E.event_name,
    SUM(P.amount_paid) AS total_revenue,
    SUM(SUM(P.amount_paid)) OVER (ORDER BY E.event_id) AS cumulative_revenue
FROM Events E
JOIN Tickets T ON E.event_id = T.event_id
JOIN Payments P ON T.ticket_id = P.ticket_id
WHERE P.payment_status = 'Success'
GROUP BY E.event_id, E.event_name
ORDER BY E.event_id;

-- Show running total of attendees registered per event

SELECT 
    E.event_id,
    E.event_name,
    COUNT(T.ticket_id) AS total_attendees,
    SUM(COUNT(T.ticket_id)) OVER (ORDER BY E.event_id) AS running_total_attendees
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id
GROUP BY E.event_id, E.event_name
ORDER BY E.event_id;


-- Categorize events based on ticket sales

SELECT 
    E.event_id,
    E.event_name,
    E.total_seats,
    COUNT(T.ticket_id) AS booked_seats,
    (E.total_seats - COUNT(T.ticket_id)) AS available_seats,
    CASE
        WHEN (E.total_seats - COUNT(T.ticket_id)) < 0.2 * E.total_seats THEN 'High Demand'
        WHEN (E.total_seats - COUNT(T.ticket_id)) BETWEEN 0.2 * E.total_seats AND 0.5 * E.total_seats THEN 'Moderate Demand'
        ELSE 'Low Demand'
    END AS demand_category
FROM Events E
LEFT JOIN Tickets T ON E.event_id = T.event_id AND T.status = 'Confirmed'
GROUP BY E.event_id, E.event_name, E.total_seats
ORDER BY E.event_id;

-- Assign payment statuses (Successful / Failed / Pending)
SELECT 
    P.payment_id,
    P.ticket_id,
    P.amount_paid,
    CASE
        WHEN P.payment_status = 'Success' THEN 'Successful'
        WHEN P.payment_status = 'Failed' THEN 'Failed'
        ELSE 'Pending'
    END AS payment_status_category,
    P.payment_date
FROM Payments P
ORDER BY P.payment_id;