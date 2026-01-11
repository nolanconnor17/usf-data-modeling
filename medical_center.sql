DROP DATABASE IF EXISTS medical_center;
CREATE DATABASE medical_center;
\c medical_center

CREATE TABLE doctors (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  specialty VARCHAR
);

CREATE TABLE patients (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  insurance VARCHAR,
  birthday DATE
);

CREATE TABLE visits (
  id SERIAL PRIMARY KEY,
  doctor_id INTEGER NOT NULL REFERENCES doctors(id),
  patient_id INTEGER NOT NULL REFERENCES patients(id),
  date DATE NOT NULL
);

CREATE TABLE diseases (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  description TEXT
);

CREATE TABLE diagnoses (
  id SERIAL PRIMARY KEY,
  visit_id INTEGER NOT NULL REFERENCES visits(id),
  disease_id INTEGER NOT NULL REFERENCES diseases(id),
  notes TEXT
);

-- Sample data
INSERT INTO doctors (name, specialty) VALUES
  ('Dr. Smith', 'Family Medicine'),
  ('Dr. Patel', 'Dermatology');

INSERT INTO patients (name, insurance, birthday) VALUES
  ('Alice Johnson', 'Blue Cross', '1985-06-12'),
  ('Bob Williams', 'Aetna', '1990-09-23');

INSERT INTO visits (doctor_id, patient_id, date) VALUES
  (1, 1, '2024-01-10'),
  (2, 1, '2024-02-15'),
  (1, 2, '2024-03-01');

INSERT INTO diseases (name, description) VALUES
  ('Hypertension', 'High blood pressure'),
  ('Eczema', 'Skin inflammation');

INSERT INTO diagnoses (visit_id, disease_id, notes) VALUES
  (1, 1, 'Monitor blood pressure'),
  (2, 2, 'Prescribed topical cream');
