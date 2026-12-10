
-- ==================================================
-- PROJECT: FLIGHT RESERVATION SYSTEM
-- DATABASE: flight_reservation_db_v2
-- DBMS: PostgreSQL
-- ==================================================


-- TABLE 1: PASSENGERS

CREATE TABLE public.passengers (
    passenger_id INTEGER GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    gender VARCHAR(10),
    date_of_birth DATE,
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_passengers
        PRIMARY KEY (passenger_id),

    CONSTRAINT chk_passenger_gender
        CHECK (gender IN ('Male', 'Female', 'Other'))
);


-- TABLE 2: AIRPORTS

CREATE TABLE public.airports (
    airport_id INTEGER GENERATED ALWAYS AS IDENTITY,
    airport_code VARCHAR(3) NOT NULL UNIQUE,
    airport_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,

    CONSTRAINT pk_airports
        PRIMARY KEY (airport_id)
);


-- TABLE 3: FLIGHTS

CREATE TABLE public.flights (
    flight_id INTEGER GENERATED ALWAYS AS IDENTITY,
    flight_number VARCHAR(10) NOT NULL UNIQUE,

    departure_airport_id INTEGER NOT NULL,
    arrival_airport_id INTEGER NOT NULL,

    departure_time TIMESTAMP NOT NULL,
    arrival_time TIMESTAMP NOT NULL,

    total_seats INTEGER NOT NULL,
    available_seats INTEGER NOT NULL,

    base_fare NUMERIC(10,2) NOT NULL,
    flight_status VARCHAR(20) DEFAULT 'Scheduled',

    CONSTRAINT pk_flights
        PRIMARY KEY (flight_id),

    CONSTRAINT fk_flight_departure
        FOREIGN KEY (departure_airport_id)
        REFERENCES public.airports(airport_id),

    CONSTRAINT fk_flight_arrival
        FOREIGN KEY (arrival_airport_id)
        REFERENCES public.airports(airport_id),

    CONSTRAINT chk_different_airports
        CHECK (departure_airport_id <> arrival_airport_id),

    CONSTRAINT chk_flight_times
        CHECK (arrival_time > departure_time),

    CONSTRAINT chk_flight_seats
        CHECK (
            total_seats > 0
            AND available_seats >= 0
            AND available_seats <= total_seats
        ),

    CONSTRAINT chk_flight_fare
        CHECK (base_fare > 0),

    CONSTRAINT chk_flight_status
        CHECK (flight_status IN (
            'Scheduled',
            'Delayed',
            'Cancelled',
            'Completed'
        ))
);


-- TABLE 4: BOOKINGS

CREATE TABLE public.bookings (
    booking_id INTEGER GENERATED ALWAYS AS IDENTITY,
    booking_reference VARCHAR(15) NOT NULL UNIQUE,

    passenger_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,

    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    seat_number VARCHAR(5) NOT NULL,

    booking_status VARCHAR(20) DEFAULT 'Confirmed',
    ticket_price NUMERIC(10,2) NOT NULL,

    CONSTRAINT pk_bookings
        PRIMARY KEY (booking_id),

    CONSTRAINT fk_booking_passenger
        FOREIGN KEY (passenger_id)
        REFERENCES public.passengers(passenger_id),

    CONSTRAINT fk_booking_flight
        FOREIGN KEY (flight_id)
        REFERENCES public.flights(flight_id),

    CONSTRAINT uq_flight_seat
        UNIQUE (flight_id, seat_number),

    CONSTRAINT chk_booking_status
        CHECK (booking_status IN (
            'Confirmed',
            'Pending',
            'Cancelled'
        )),

    CONSTRAINT chk_ticket_price
        CHECK (ticket_price > 0)
);


-- TABLE 5: PAYMENTS

CREATE TABLE public.payments (
    payment_id INTEGER GENERATED ALWAYS AS IDENTITY,
    booking_id INTEGER NOT NULL UNIQUE,

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(10,2) NOT NULL,

    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',

    transaction_reference VARCHAR(30) UNIQUE,

    CONSTRAINT pk_payments
        PRIMARY KEY (payment_id),

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (booking_id)
        REFERENCES public.bookings(booking_id),

    CONSTRAINT chk_payment_amount
        CHECK (amount > 0),

    CONSTRAINT chk_payment_method
        CHECK (payment_method IN (
            'UPI',
            'Credit Card',
            'Debit Card',
            'Net Banking'
        )),

    CONSTRAINT chk_payment_status
        CHECK (payment_status IN (
            'Successful',
            'Failed',
            'Pending',
            'Refunded'
        ))
);


SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;



INSERT INTO airports
(airport_code, airport_name, city, country)
VALUES
('BLR', 'Kempegowda International Airport', 'Bangalore', 'India'),
('DEL', 'Indira Gandhi International Airport', 'Delhi', 'India'),
('BOM', 'Chhatrapati Shivaji Maharaj Airport', 'Mumbai', 'India'),
('HYD', 'Rajiv Gandhi International Airport', 'Hyderabad', 'India'),
('MAA', 'Chennai International Airport', 'Chennai', 'India'),
('CCU', 'Netaji Subhas Chandra Bose Airport', 'Kolkata', 'India'),
('GOI', 'Dabolim Airport', 'Goa', 'India'),
('COK', 'Cochin International Airport', 'Kochi', 'India');



INSERT INTO passengers
(first_name, last_name, email, phone, gender, date_of_birth, city)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876500001', 'Male', '1998-05-12', 'Bangalore'),
('Priya', 'Reddy', 'priya@gmail.com', '9876500002', 'Female', '2000-08-21', 'Hyderabad'),
('Arjun', 'Patel', 'arjun@gmail.com', '9876500003', 'Male', '1995-02-15', 'Mumbai'),
('Sneha', 'Kumar', 'sneha@gmail.com', '9876500004', 'Female', '1999-11-30', 'Chennai'),
('Vikram', 'Singh', 'vikram@gmail.com', '9876500005', 'Male', '1996-07-19', 'Delhi'),
('Ananya', 'Das', 'ananya@gmail.com', '9876500006', 'Female', '2001-04-10', 'Kolkata'),
('Kiran', 'Rao', 'kiran@gmail.com', '9876500007', 'Male', '1997-09-25', 'Bangalore'),
('Meera', 'Nair', 'meera@gmail.com', '9876500008', 'Female', '1998-12-05', 'Kochi'),
('Aditya', 'Verma', 'aditya@gmail.com', '9876500009', 'Male', '1994-03-17', 'Delhi'),
('Divya', 'Shah', 'divya@gmail.com', '9876500010', 'Female', '2002-06-14', 'Mumbai'),
('Rohan', 'Mehta', 'rohan@gmail.com', '9876500011', 'Male', '1999-01-22', 'Goa'),
('Pooja', 'Joshi', 'pooja@gmail.com', '9876500012', 'Female', '1997-10-08', 'Pune'),
('Suresh', 'Naik', 'suresh@gmail.com', '9876500013', 'Male', '1993-08-11', 'Goa'),
('Neha', 'Gupta', 'neha@gmail.com', '9876500014', 'Female', '2000-02-28', 'Delhi'),
('Manoj', 'Kulkarni', 'manoj@gmail.com', '9876500015', 'Male', '1996-12-19', 'Pune');




INSERT INTO flights
(flight_number, departure_airport_id, arrival_airport_id,
 departure_time, arrival_time, total_seats,
 available_seats, base_fare, flight_status)
VALUES
('AI101', 1, 2, '2027-01-10 06:00', '2027-01-10 08:45', 180, 178, 5500, 'Scheduled'),
('AI102', 2, 3, '2027-01-11 09:00', '2027-01-11 11:10', 180, 179, 4800, 'Scheduled'),
('AI103', 3, 4, '2027-01-12 12:00', '2027-01-12 13:30', 180, 178, 4200, 'Scheduled'),
('AI104', 4, 1, '2027-01-13 15:00', '2027-01-13 16:20', 180, 179, 3900, 'Scheduled'),
('AI105', 1, 5, '2027-01-14 07:00', '2027-01-14 08:10', 180, 178, 3500, 'Scheduled'),
('AI106', 5, 6, '2027-01-15 10:00', '2027-01-15 12:20', 180, 179, 5100, 'Scheduled'),
('AI107', 6, 2, '2027-01-16 14:00', '2027-01-16 16:30', 180, 179, 6000, 'Scheduled'),
('AI108', 2, 1, '2027-01-17 18:00', '2027-01-17 20:45', 180, 179, 5600, 'Scheduled'),
('AI109', 3, 7, '2027-01-18 08:00', '2027-01-18 09:15', 180, 179, 3200, 'Scheduled'),
('AI110', 7, 1, '2027-01-19 11:00', '2027-01-19 12:20', 180, 179, 3400, 'Scheduled'),
('AI111', 4, 2, '2027-01-20 16:00', '2027-01-20 18:30', 180, 179, 4900, 'Scheduled'),
('AI112', 1, 3, '2027-01-21 20:00', '2027-01-21 22:10', 180, 179, 4500, 'Scheduled');


INSERT INTO bookings
(booking_reference, passenger_id, flight_id,
 booking_date, seat_number, booking_status, ticket_price)
VALUES
('BK1001', 1, 1, '2026-12-01 10:00', '12A', 'Confirmed', 5500),
('BK1002', 2, 1, '2026-12-01 11:00', '12B', 'Confirmed', 5500),
('BK1003', 3, 2, '2026-12-02 09:30', '15A', 'Confirmed', 4800),
('BK1004', 4, 3, '2026-12-02 12:00', '16B', 'Confirmed', 4200),
('BK1005', 5, 3, '2026-12-03 14:00', '16C', 'Confirmed', 4200),
('BK1006', 6, 4, '2026-12-03 15:30', '10A', 'Confirmed', 3900),
('BK1007', 7, 5, '2026-12-04 08:00', '11A', 'Confirmed', 3500),
('BK1008', 8, 5, '2026-12-04 09:00', '11B', 'Confirmed', 3500),
('BK1009', 9, 6, '2026-12-05 10:00', '14A', 'Confirmed', 5100),
('BK1010', 10, 7, '2026-12-05 11:30', '18A', 'Pending', 6000),
('BK1011', 11, 8, '2026-12-06 13:00', '20A', 'Confirmed', 5600),
('BK1012', 12, 9, '2026-12-06 14:00', '21A', 'Confirmed', 3200),
('BK1013', 13, 10, '2026-12-07 16:00', '22A', 'Cancelled', 3400),
('BK1014', 14, 11, '2026-12-07 17:30', '23A', 'Pending', 4900),
('BK1015', 15, 12, '2026-12-08 18:00', '24A', 'Confirmed', 4500);


INSERT INTO payments
(booking_id, payment_date, amount, payment_method,
 payment_status, transaction_reference)
VALUES
(1, '2026-12-01 10:05', 5500, 'UPI', 'Successful', 'TXN10001'),
(2, '2026-12-01 11:05', 5500, 'Credit Card', 'Successful', 'TXN10002'),
(3, '2026-12-02 09:35', 4800, 'Debit Card', 'Successful', 'TXN10003'),
(4, '2026-12-02 12:05', 4200, 'UPI', 'Successful', 'TXN10004'),
(5, '2026-12-03 14:05', 4200, 'Net Banking', 'Successful', 'TXN10005'),
(6, '2026-12-03 15:35', 3900, 'UPI', 'Successful', 'TXN10006'),
(7, '2026-12-04 08:05', 3500, 'Credit Card', 'Successful', 'TXN10007'),
(8, '2026-12-04 09:05', 3500, 'UPI', 'Successful', 'TXN10008'),
(9, '2026-12-05 10:05', 5100, 'Debit Card', 'Successful', 'TXN10009'),
(10, '2026-12-05 11:35', 6000, 'UPI', 'Pending', 'TXN10010'),
(11, '2026-12-06 13:05', 5600, 'Credit Card', 'Successful', 'TXN10011'),
(12, '2026-12-06 14:05', 3200, 'UPI', 'Successful', 'TXN10012'),
(13, '2026-12-07 16:05', 3400, 'Debit Card', 'Refunded', 'TXN10013'),
(14, '2026-12-07 17:35', 4900, 'Net Banking', 'Failed', 'TXN10014'),
(15, '2026-12-08 18:05', 4500, 'UPI', 'Successful', 'TXN10015');



SELECT 'airports' AS table_name, COUNT(*) AS total_records
FROM airports

UNION ALL

SELECT 'passengers', COUNT(*) FROM passengers

UNION ALL

SELECT 'flights', COUNT(*) FROM flights

UNION ALL

SELECT 'bookings', COUNT(*) FROM bookings

UNION ALL

SELECT 'payments', COUNT(*) FROM payments;


/*Query 1: Display all passengers*/
SELECT * FROM passengers;


/*Query 2: Find passengers from Bangalore*/
SELECT first_name, last_name, city
FROM passengers
WHERE city = 'Bangalore';

/*Query 3: Find flights with available seats*/
SELECT available_seats,flight_number 
FROM flights
WHERE available_seats >= 0;

/*Query 4: Display flights in descending order of fare*/
SELECT flight_number, base_fare
FROM flights
ORDER BY base_fare DESC;

/*Query 5: Find passengers whose names start with A*/
SELECT *
FROM passengers
WHERE first_name LIKE 'A%';

/*Query 6: Find passengers from Delhi or Mumbai*/
SELECT *
FROM passengers
WHERE city = 'Delhi'
   OR city = 'Mumbai';

/*Query 7: */
SELECT
    p.first_name,
    p.last_name,
    b.booking_id
FROM passengers p
INNER JOIN bookings b
ON p.passenger_id = b.passenger_id;

SELECT
    p.passenger_id,
    p.first_name,
    b.booking_id
FROM passengers p
LEFT JOIN bookings b
ON p.passenger_id = b.passenger_id;

SELECT
    p.first_name,
    b.booking_id,
    b.booking_reference
FROM passengers p
RIGHT JOIN bookings b
ON p.passenger_id = b.passenger_id;

SELECT
    p.passenger_id,
    p.first_name,
    b.booking_id
FROM passengers p
FULL OUTER JOIN bookings b
ON p.passenger_id = b.passenger_id;
