-- Libraray Management Project
CREATE DATABASE lib_management;
USE lib_management;

-- creating a barnch table
DROP TABLE IF EXISTS branch;
CREATE TABLE branch
(
branch_id VARCHAR(10) PRIMARY KEY,
manager_id VARCHAR(10),
branch_address VARCHAR(55),
contact_no VARCHAR(10)

);
-- creating a barnch table
DROP TABLE IF EXISTS employees;
CREATE TABLE employees
(
emp_id	VARCHAR (10) PRIMARY KEY,
emp_name VARCHAR (25),
position VARCHAR (15),	
salary INT,	
branch_id VARCHAR (25) -- foreign key
);
-- creating books table
DROP TABLE IF EXISTS books;
CREATE TABLE books
(
isbn VARCHAR(20) PRIMARY KEY,
book_title VARCHAR(75),
category VARCHAR (10),	
rental_price FLOAT,	
status VARCHAR(15),
author VARCHAR(35),
publisher VARCHAR(55)

);

-- creating members table
DROP TABLE IF EXISTS members;
CREATE TABLE members
(
member_id VARCHAR(15) PRIMARY KEY,
member_name VARCHAR(20),	
member_address VARCHAR(20),	
reg_date DATE
);

-- creating issued_status table
DROP TABLE IF EXISTS issued_status;
CREATE TABLE issued_status
(
issued_id VARCHAR(10) PRIMARY KEY,
issued_member_id VARCHAR(10), -- foreign key
issued_book_name VARCHAR(75),	
issued_date	DATE,
issued_book_isbn VARCHAR(25), -- foreign key
issued_emp_id VARCHAR(10) -- foreign key
);

-- creating return_status table
DROP TABLE IF EXISTS return_status;
CREATE TABLE return_status
(
return_id VARCHAR(20) PRIMARY KEY,
issued_id VARCHAR(20), -- foreign key
return_book_name VARCHAR(75),
return_date	DATE,
return_book_isbn VARCHAR(20)
);

-- Adding Foreign key

ALTER TABLE issued_status
ADD CONSTRAINT fk_members_id
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books_isbn
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_emp_id
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);

ALTER TABLE employees
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_issued_id
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);




