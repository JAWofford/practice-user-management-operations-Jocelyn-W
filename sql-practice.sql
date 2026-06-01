-- insert new data into the table
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 35);

-- Insert more data into the table
INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 
 -- Checking what we have
 SELECT * FROM users;
 
 -- update a user
 UPDATE users SET firstName = 'Jane', lastName = 'Doe' WHERE username = 'jdoe';
 
 -- delete a user
 DELETE FROM users WHERE username = 'jdoe';

-- select users with last name Doe.
SELECT firstName, lastName FROM users WHERE lastName = 'Doe';

-- select based on combined conditions.  Changed to search for Bob instead of John since we deleted him.
SELECT * FROM users WHERE lastName = 'Doe' AND firstName = 'Bob';

-- Select with an OR statement.  Changed John to Peter since we deleted John
SELECT * FROM users WHERE lastName = 'Doe' OR firstName = 'Peter';

-- Select using a NOT keyword.  I mean just gonna be Bob again.
SELECT * FROM users WHERE lastName = 'Doe' AND NOT firstName = 'John';

-- Select using grouped conditionals.  Changed from the curriculum because nothing would return with Doe example.
SELECT * FROM users WHERE lastName = 'Jones' AND (firstName = 'Eve' OR firstName = 'Ivy');

-- using an alias
SELECT firstName AS First, lastName AS Last FROM users;

-- calculated temporary field with mathmatical operator
SELECT username, age + 10 AS ageIn10Years FROM users;

-- calculated temporary field with string operator
SELECT concat(firstName, ' ', lastName) AS fullName FROM users;

-- sorting by age in descending order
SELECT * FROM users ORDER BY age DESC;

-- sorting by multiple columns last name in ascending order then first name.
SELECT * FROM users ORDER BY lastName ASC, firstName ASC;

-- limiting the number of rows displayed to five rows.
SELECT * FROM users LIMIT 5;

-- using offset to display the next five rows
SELECT * FROM users LIMIT 5 OFFSET 5;

-- creating pages with limit, offset and order by.Wont work because we only have 20 records. 
SELECT * FROM users ORDER BY lastName ASC LIMIT 10 OFFSET 20;
