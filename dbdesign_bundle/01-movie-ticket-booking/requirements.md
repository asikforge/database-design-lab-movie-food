# Movie Ticket Booking System — Requirements

## Overview
Beginner-level relational database design for a movie ticket booking platform.

## Tables
### Users
- User ID (PK), unique username, unique email
- Membership type: Regular / Premium
- Wallet balance
- Account status: Active / Suspended

### Movies
- Movie ID (PK), movie title, genre, hall/cinema location
- Ticket price
- Movie status: Now Showing / Coming Soon

### Bookings
- Booking ID (PK)
- User ID (FK to Users), Movie ID (FK to Movies)
- Booking date, cancellation date (NULL if not cancelled)
- Number of seats
- Booking status: Confirmed / Cancelled / Pending

## Relationships
- One User can have many Bookings (1:N).
- One Movie can have many Bookings (1:N).
- Users and Movies form a logical many-to-many relationship resolved by Bookings.
- Each Booking references exactly one User and one Movie.

## Constraints
Unique username/email; positive ticket price; at least one seat; valid status values; cancellation date may be NULL.
