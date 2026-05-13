INSERT INTO citizen (name, address, contact, aadhaar_no, income)
VALUES (
  'Ayush',
  ROW('Street 1', 'cal', 111),
  ROW('9999999999', 'xyz@mail.com'),
  'AAD123',
  50000
);