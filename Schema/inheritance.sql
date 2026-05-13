CREATE TABLE citizen (
  aadhaar_no TEXT,
  income NUMERIC
) INHERITS (person);

CREATE TABLE government_staff (
  department TEXT,
  salary NUMERIC
) INHERITS (person);