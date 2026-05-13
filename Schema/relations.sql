CREATE TABLE vehicle (
  id SERIAL PRIMARY KEY,
  owner_id INT,
  info vehicle_info
);

CREATE TABLE complaint (
  id SERIAL PRIMARY KEY,
  citizen_id INT,
  description TEXT,
  status TEXT DEFAULT 'OPEN'
);