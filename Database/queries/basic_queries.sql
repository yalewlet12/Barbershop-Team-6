-- Barbershop Appointment System
-- PostgreSQL database queries
-- Read-only examples

-- 1. Display all users (do not publish real user data)
SELECT id, full_name, email, phone_number, role
FROM users;

-- 2. Display active barbers
SELECT *
FROM barbers
WHERE active = TRUE;

-- 3. Display active services
SELECT id, name, description, price, duration_minutes
FROM services
WHERE active = TRUE;

-- 4. Display barber schedules
SELECT *
FROM barber_schedules
ORDER BY barber_id, day_of_week;

-- 5. Display appointments by date
SELECT *
FROM appointments
ORDER BY appointment_date, start_time;

-- 6. Count appointments by status
SELECT status, COUNT(*) AS total
FROM appointments
GROUP BY status;

-- 7. Display unread notification counts by user
SELECT user_id, COUNT(*) AS unread_count
FROM appointment_notifications
WHERE read = FALSE
GROUP BY user_id;

-- 8. Count records in each main table
SELECT 'users' AS table_name, COUNT(*) AS total FROM users
UNION ALL
SELECT 'barbers', COUNT(*) FROM barbers
UNION ALL
SELECT 'services', COUNT(*) FROM services
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments;