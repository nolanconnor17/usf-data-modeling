-- psql < outer_space.sql

DROP DATABASE IF EXISTS outer_space;
CREATE DATABASE outer_space;
\c outer_space

CREATE TABLE galaxies (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

CREATE TABLE stars (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE,
  galaxy_id INTEGER NOT NULL REFERENCES galaxies(id)
);

CREATE TABLE planets (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE,
  orbital_period_in_years FLOAT NOT NULL CHECK (orbital_period_in_years > 0),
  orbits_around_id INTEGER NOT NULL REFERENCES stars(id)
);

CREATE TABLE moons (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE,
  planet_id INTEGER NOT NULL REFERENCES planets(id) ON DELETE CASCADE
);

-- Insert data
INSERT INTO galaxies (name) VALUES ('Milky Way');

INSERT INTO stars (name, galaxy_id) VALUES
  ('The Sun', (SELECT id FROM galaxies WHERE name='Milky Way')),
  ('Proxima Centauri', (SELECT id FROM galaxies WHERE name='Milky Way')),
  ('Gliese 876', (SELECT id FROM galaxies WHERE name='Milky Way'));

INSERT INTO planets (name, orbital_period_in_years, orbits_around_id) VALUES
  ('Earth', 1.00, (SELECT id FROM stars WHERE name='The Sun')),
  ('Mars', 1.88, (SELECT id FROM stars WHERE name='The Sun')),
  ('Venus', 0.62, (SELECT id FROM stars WHERE name='The Sun')),
  ('Neptune', 164.8, (SELECT id FROM stars WHERE name='The Sun')),
  ('Proxima Centauri b', 0.03, (SELECT id FROM stars WHERE name='Proxima Centauri')),
  ('Gliese 876 b', 0.23, (SELECT id FROM stars WHERE name='Gliese 876'));

INSERT INTO moons (name, planet_id) VALUES
  ('The Moon', (SELECT id FROM planets WHERE name='Earth')),
  ('Phobos', (SELECT id FROM planets WHERE name='Mars')),
  ('Deimos', (SELECT id FROM planets WHERE name='Mars')),

  ('Naiad', (SELECT id FROM planets WHERE name='Neptune')),
  ('Thalassa', (SELECT id FROM planets WHERE name='Neptune')),
  ('Despina', (SELECT id FROM planets WHERE name='Neptune')),
  ('Galatea', (SELECT id FROM planets WHERE name='Neptune')),
  ('Larissa', (SELECT id FROM planets WHERE name='Neptune')),
  ('S/2004 N 1', (SELECT id FROM planets WHERE name='Neptune')),
  ('Proteus', (SELECT id FROM planets WHERE name='Neptune')),
  ('Triton', (SELECT id FROM planets WHERE name='Neptune')),
  ('Nereid', (SELECT id FROM planets WHERE name='Neptune')),
  ('Halimede', (SELECT id FROM planets WHERE name='Neptune')),
  ('Sao', (SELECT id FROM planets WHERE name='Neptune')),
  ('Laomedeia', (SELECT id FROM planets WHERE name='Neptune')),
  ('Psamathe', (SELECT id FROM planets WHERE name='Neptune')),
  ('Neso', (SELECT id FROM planets WHERE name='Neptune'));
