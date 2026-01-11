-- psql < music.sql

DROP DATABASE IF EXISTS music;

CREATE DATABASE music;

\c music

CREATE TABLE artists (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

CREATE TABLE albums (
  id SERIAL PRIMARY KEY,
  title VARCHAR NOT NULL,
  release_date DATE NOT NULL
);

CREATE TABLE songs (
  id SERIAL PRIMARY KEY,
  title VARCHAR NOT NULL,
  duration_in_seconds INTEGER NOT NULL CHECK (duration_in_seconds > 0),
  album_id INTEGER NOT NULL REFERENCES albums(id) ON DELETE CASCADE
);

CREATE TABLE producers (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

-- Many-to-many: songs can have multiple artists
CREATE TABLE song_artists (
  song_id INTEGER NOT NULL REFERENCES songs(id) ON DELETE CASCADE,
  artist_id INTEGER NOT NULL REFERENCES artists(id) ON DELETE CASCADE,
  PRIMARY KEY (song_id, artist_id)
);

-- Many-to-many: albums can have multiple artists
CREATE TABLE album_artists (
  album_id INTEGER NOT NULL REFERENCES albums(id) ON DELETE CASCADE,
  artist_id INTEGER NOT NULL REFERENCES artists(id) ON DELETE CASCADE,
  PRIMARY KEY (album_id, artist_id)
);

-- Many-to-many: songs can have multiple producers
CREATE TABLE song_producers (
  song_id INTEGER NOT NULL REFERENCES songs(id) ON DELETE CASCADE,
  producer_id INTEGER NOT NULL REFERENCES producers(id) ON DELETE CASCADE,
  PRIMARY KEY (song_id, producer_id)
);

-- Insert artists
INSERT INTO artists (name) VALUES
  ('Hanson'),
  ('Queen'),
  ('Mariah Cary'),
  ('Boyz II Men'),
  ('Lady Gaga'),
  ('Bradley Cooper'),
  ('Nickelback'),
  ('Jay Z'),
  ('Alicia Keys'),
  ('Katy Perry'),
  ('Juicy J'),
  ('Maroon 5'),
  ('Christina Aguilera'),
  ('Avril Lavigne'),
  ('Destiny''s Child');

-- Insert albums
INSERT INTO albums (title, release_date) VALUES
  ('Middle of Nowhere', '1997-04-15'),
  ('A Night at the Opera', '1975-10-31'),
  ('Daydream', '1995-11-14'),
  ('A Star Is Born', '2018-09-27'),
  ('Silver Side Up', '2001-08-21'),
  ('The Blueprint 3', '2009-10-20'),
  ('Prism', '2013-12-17'),
  ('Hands All Over', '2011-06-21'),
  ('Let Go', '2002-05-14'),
  ('The Writing''s on the Wall', '1999-11-07');

-- Insert songs
INSERT INTO songs (title, duration_in_seconds, album_id) VALUES
  ('MMMBop', 238, 1),
  ('Bohemian Rhapsody', 355, 2),
  ('One Sweet Day', 282, 3),
  ('Shallow', 216, 4),
  ('How You Remind Me', 223, 5),
  ('New York State of Mind', 276, 6),
  ('Dark Horse', 215, 7),
  ('Moves Like Jagger', 201, 8),
  ('Complicated', 244, 9),
  ('Say My Name', 240, 10);

-- Link songs to artists
INSERT INTO song_artists (song_id, artist_id) VALUES
  (1, 1),   -- MMMBop by Hanson
  (2, 2),   -- Bohemian Rhapsody by Queen
  (3, 3),   -- One Sweet Day by Mariah Cary
  (3, 4),   -- One Sweet Day by Boyz II Men
  (4, 5),   -- Shallow by Lady Gaga
  (4, 6),   -- Shallow by Bradley Cooper
  (5, 7),   -- How You Remind Me by Nickelback
  (6, 8),   -- New York State of Mind by Jay Z
  (6, 9),   -- New York State of Mind by Alicia Keys
  (7, 10),  -- Dark Horse by Katy Perry
  (7, 11),  -- Dark Horse by Juicy J
  (8, 12),  -- Moves Like Jagger by Maroon 5
  (8, 13),  -- Moves Like Jagger by Christina Aguilera
  (9, 14),  -- Complicated by Avril Lavigne
  (10, 15); -- Say My Name by Destiny's Child

-- Link albums to artists
INSERT INTO album_artists (album_id, artist_id) VALUES
  (1, 1),   -- Middle of Nowhere by Hanson
  (2, 2),   -- A Night at the Opera by Queen
  (3, 3),   -- Daydream by Mariah Cary
  (4, 5),   -- A Star Is Born by Lady Gaga
  (4, 6),   -- A Star Is Born by Bradley Cooper
  (5, 7),   -- Silver Side Up by Nickelback
  (6, 8),   -- The Blueprint 3 by Jay Z
  (7, 10),  -- Prism by Katy Perry
  (8, 12),  -- Hands All Over by Maroon 5
  (9, 14),  -- Let Go by Avril Lavigne
  (10, 15); -- The Writing's on the Wall by Destiny's Child

-- Insert producers
INSERT INTO producers (name) VALUES
  ('Dust Brothers'),
  ('Stephen Lironi'),
  ('Roy Thomas Baker'),
  ('Walter Afanasieff'),
  ('Benjamin Rice'),
  ('Rick Parashar'),
  ('Al Shux'),
  ('Max Martin'),
  ('Cirkut'),
  ('Shellback'),
  ('Benny Blanco'),
  ('The Matrix'),
  ('Darkchild');

-- Link songs to producers
INSERT INTO song_producers (song_id, producer_id) VALUES
  (1, 1),   -- MMMBop by Dust Brothers
  (1, 2),   -- MMMBop by Stephen Lironi
  (2, 3),   -- Bohemian Rhapsody by Roy Thomas Baker
  (3, 4),   -- One Sweet Day by Walter Afanasieff
  (4, 5),   -- Shallow by Benjamin Rice
  (5, 6),   -- How You Remind Me by Rick Parashar
  (6, 7),   -- New York State of Mind by Al Shux
  (7, 8),   -- Dark Horse by Max Martin
  (7, 9),   -- Dark Horse by Cirkut
  (8, 10),  -- Moves Like Jagger by Shellback
  (8, 11),  -- Moves Like Jagger by Benny Blanco
  (9, 12),  -- Complicated by The Matrix
  (10, 13); -- Say My Name by Darkchild