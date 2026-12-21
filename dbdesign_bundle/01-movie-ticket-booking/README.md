# Movie Ticket Booking System

A beginner-level relational database design exercise.

## Tables
- `users`: user profile, membership, wallet and account status.
- `movies`: movie details, hall location, ticket price and status.
- `bookings`: booking records linking one user with one movie.

## Relationships
- `users (1) → (N) bookings`
- `movies (1) → (N) bookings`
- Users and Movies are logically many-to-many through `bookings`.

## Files
`requirements.md` contains business rules; `erd.png` contains the ER diagram; `schema.sql` contains PostgreSQL DDL.

## Setup
Create a PostgreSQL database, connect to it, then execute `schema.sql`.
