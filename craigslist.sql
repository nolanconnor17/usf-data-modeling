DROP DATABASE IF EXISTS craigslist;
CREATE DATABASE craigslist;
\c craigslist

CREATE TABLE regions (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR NOT NULL UNIQUE,
  encrypted_password VARCHAR NOT NULL,
  preferred_region_id INTEGER REFERENCES regions(id)
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

CREATE TABLE posts (
  id SERIAL PRIMARY KEY,
  title VARCHAR NOT NULL,
  body TEXT NOT NULL,
  location VARCHAR NOT NULL,
  user_id INTEGER NOT NULL REFERENCES users(id),
  region_id INTEGER NOT NULL REFERENCES regions(id),
  category_id INTEGER NOT NULL REFERENCES categories(id),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Sample data
INSERT INTO regions (name) VALUES
  ('San Francisco'),
  ('Atlanta'),
  ('Seattle');

INSERT INTO users (username, encrypted_password, preferred_region_id) VALUES
  ('john_sf', 'hashed_pw_123', 1),
  ('sarah_atl', 'hashed_pw_456', 2);

INSERT INTO categories (name) VALUES
  ('Housing'),
  ('Jobs'),
  ('For Sale'),
  ('Services');

INSERT INTO posts (title, body, location, user_id, region_id, category_id) VALUES
  ('Apartment for Rent', '2BR in downtown with great views', '123 Market St', 1, 1, 1),
  ('Bike for Sale', 'Mountain bike, excellent condition, barely used', 'Midtown', 2, 2, 3);
