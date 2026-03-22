USE rideshare_db;

-- =====================================================
-- USERS
-- =====================================================
INSERT INTO users (name, email, phone, role, avg_rating)
VALUES
('John Miller', 'john.miller@example.com', '555-1010', 'driver', 4.8),
('Sarah Kim', 'sarah.kim@example.com', '555-2020', 'passenger', 4.6),
('David Lee', 'david.lee@example.com', '555-3030', 'both', 4.9),
('Emily Rodriguez', 'emily.r@example.com', '555-4040', 'passenger', 4.7),
('Michael Brown', 'mike.b@example.com', '555-5050', 'driver', 4.5);

-- =====================================================
-- VEHICLES (assigned to drivers)
-- vehicles.owner_user_id → must match users.user_id
-- =====================================================
INSERT INTO vehicles (owner_user_id, plate_no, make, model, year, color, capacity)
VALUES
(1, 'ABC123', 'Toyota', 'Camry', 2018, 'Silver', 4),
(3, 'XYZ789', 'Honda', 'Civic', 2020, 'Blue', 4),
(5, 'JKL456', 'Tesla', 'Model 3', 2021, 'White', 5);

-- =====================================================
-- TRIPS (created by drivers)
-- trips.driver_user_id → must be a user with role driver/both
-- trips.vehicle_id → must exist in vehicles
-- =====================================================
INSERT INTO trips (driver_user_id, vehicle_id, origin, destination, departure_time, arrival_time, seat_price, seats_total)
VALUES
(1, 1, 'Columbia, MO', 'Kansas City, MO', '2025-12-10 09:00:00', '2025-12-10 11:00:00', 25.00, 4),
(3, 2, 'Columbia, MO', 'St. Louis, MO', '2025-12-12 14:00:00', '2025-12-12 16:00:00', 30.00, 4),
(5, 3, 'Columbia, MO', 'Jefferson City, MO', '2025-12-15 08:30:00', '2025-12-15 09:10:00', 15.00, 5);

-- =====================================================
-- RESERVATIONS (passengers booking trips)
-- reservations.trip_id → must exist in trips
-- reservations.passenger_user_id → passenger/both user
-- =====================================================
INSERT INTO reservations (trip_id, passenger_user_id, seats_reserved, status)
VALUES
(1, 2, 1, 'confirmed'),
(1, 4, 1, 'pending'),
(2, 2, 2, 'confirmed'),
(3, 4, 1, 'confirmed');

-- =====================================================
-- PAYMENTS (one payment per confirmed reservation)
-- payments.reservation_id → must match reservations.reservation_id
-- =====================================================
INSERT INTO payments (reservation_id, payer_user_id, amount, method, status, paid_at)
VALUES
(1, 2, 25.00, 'card', 'captured', '2025-12-01 10:00:00'),
(3, 2, 60.00, 'paypal', 'captured', '2025-12-02 14:05:00'),
(4, 4, 15.00, 'cash', 'captured', '2025-12-03 09:20:00');

-- =====================================================
-- FEEDBACK (only once per passenger per trip)
-- feedback.trip_id → must exist
-- feedback.reviewer_user_id → the passenger
-- feedback.reviewee_user_id → the driver
-- enforce unique (trip_id, reviewer_user_id)
-- =====================================================
INSERT INTO feedback (trip_id, reviewer_user_id, reviewee_user_id, rating, comments)
VALUES
(1, 2, 1, 5, 'Great driver, smooth ride!'),
(2, 2, 3, 4, 'Comfortable trip. A bit delayed leaving.'),
(3, 4, 5, 5, 'Fast and clean car!');

SHOW TABLES;
