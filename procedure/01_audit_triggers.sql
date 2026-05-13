CREATE TABLE complaint_audit (
  id SERIAL,
  complaint_id INT,
  action TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION complaint_audit_fn()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO complaint_audit (complaint_id, action)
  VALUES (NEW.id, 'INSERT');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_complaint_audit
AFTER INSERT ON complaint
FOR EACH ROW
EXECUTE FUNCTION complaint_audit_fn();