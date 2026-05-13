CREATE OR REPLACE PROCEDURE add_complaint(
  c_id INT,
  desc TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
  INSERT INTO complaint (citizen_id, description)
  VALUES (c_id, desc);
END;
$$;