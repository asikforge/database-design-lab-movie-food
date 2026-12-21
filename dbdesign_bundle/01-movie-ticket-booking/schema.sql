-- Movie Ticket Booking System (PostgreSQL)
CREATE TYPE membership_type AS ENUM ('Regular','Premium');
CREATE TYPE user_account_status AS ENUM ('Active','Suspended');
CREATE TYPE movie_status AS ENUM ('Now Showing','Coming Soon');
CREATE TYPE booking_status AS ENUM ('Confirmed','Cancelled','Pending');

CREATE TABLE users (
  user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  membership_type membership_type NOT NULL DEFAULT 'Regular',
  wallet_balance NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (wallet_balance >= 0),
  account_status user_account_status NOT NULL DEFAULT 'Active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE movies (
  movie_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  movie_title VARCHAR(200) NOT NULL,
  genre VARCHAR(80) NOT NULL,
  hall_location VARCHAR(200) NOT NULL,
  ticket_price NUMERIC(10,2) NOT NULL CHECK (ticket_price > 0),
  movie_status movie_status NOT NULL DEFAULT 'Coming Soon',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE bookings (
  booking_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
  movie_id BIGINT NOT NULL REFERENCES movies(movie_id) ON DELETE RESTRICT,
  booking_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  cancellation_date TIMESTAMPTZ,
  number_of_seats INT NOT NULL CHECK (number_of_seats >= 1),
  booking_status booking_status NOT NULL DEFAULT 'Pending',
  CHECK ((booking_status = 'Cancelled' AND cancellation_date IS NOT NULL)
      OR (booking_status <> 'Cancelled' AND cancellation_date IS NULL))
);

CREATE INDEX idx_bookings_user_id ON bookings(user_id);
CREATE INDEX idx_bookings_movie_id ON bookings(movie_id);
