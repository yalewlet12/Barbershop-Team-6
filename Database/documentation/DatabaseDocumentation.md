\# Barbershop Appointment System

\## Database Documentation

\### 1. Database Information

\- Database Name: barbershop_db

\- Database Management System: PostgreSQL

\- PostgreSQL Version: 16.16

\- Host: localhost

\- Port: 5432

\### 2. Database Tables

The database contains seven tables:

1\. users

2\. barbers

3\. barber_schedules

4\. services

5\. appointments

6\. appointment_notifications

7\. jdbc_test

\### 3. Table Descriptions

\- users: Stores user account information and roles.

\- barbers: Stores barber information linked to user accounts.

\- barber_schedules: Stores barber working days, hours, and break times.

\- services: Stores available barbershop services, prices, and durations.

\- appointments: Stores customer appointment bookings and their statuses.

\- appointment_notifications: Stores appointment-related notifications.

\- jdbc_test: Auxiliary table used for JDBC testing.

\### 4. Database Relationships

The expected relationships based on the table columns are:

\- barbers.user_id references users.id.

\- barber_schedules.barber_id references barbers.id.

\- appointments.barber_id references barbers.id.

\- appointments.customer_id references users.id.

\- appointments.service_id references services.id.

\- appointment_notifications.appointment_id references appointments.id.

\- appointment_notifications.user_id references users.id.

Confirm the actual foreign-key constraints using the exported schema.

\### 5. Database Files

\- schema/barbershop_schema.sql: PostgreSQL schema export.

\- queries/basic_queries.sql: Example database queries.

\### 6. Security

\- Database passwords must not be committed to GitHub.

\- User password hashes and private user records must not be published.

\- Database backups containing user data must be kept private.

\### 7. Developer

Database Developer: Biniyam
