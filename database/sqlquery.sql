SELECT * FROM books;
SELECT * FROM branch;
SELECT * FROM employees;
SELECT * FROM issued_status;
SELECT * FROM return_status;
SELECT * FROM members;

-- APPLYING CRUD OPERATIONS
-- Task 1.Create a New Book Recor --"978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"
INSERT INTO books(isbn, book_title,	category,	rental_price,	status,	author,	publisher)
VALUES('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
SELECT * FROM books;

-- Task 2: Update an Existing Member's Address
UPDATE members
SET member_address = '125 Main St'
WHERE member_id = 'C101' ;

-- Task 3: Delete a Record from the Issued Status Table -- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.
DELETE FROM issued_status
WHERE issued_id = 'IS130';
SELECT * FROM issued_status;

-- Task 4: Retrieve All Books Issued by a Specific Employee -- Objective: Select all books issued by the employee with emp_id = 'E101'.
SELECT * FROM issued_status
WHERE issued_emp_id = 'E101' ;
-- Task 5: List Members Who Have Issued More Than One Book -- Objective: Use GROUP BY to find members who have issued more than one book.
SELECT issued_emp_id, 
COUNT(issued_id) as total_book_issued
FROM issued_status
GROUP BY 1
HAVING COUNT(issued_id)>1;

-- Applying CTAS (Choose table as select)
-- Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**
CREATE TABLE book_counts
AS
SELECT 
b.isbn,b.book_title, COUNT(ist.issued_id) AS no_issued
FROM books as b
JOIN issued_status as ist
ON ist.issued_book_isbn = b.isbn
GROUP BY 1, 2;

SELECT * FROM book_counts;

-- Task 7: Retreive all book in a specific category
SELECT book_title, category FROM books
WHERE category = 'fantasy';

-- Task 8: Find total rental income by category
SELECT SUM(rental_price) as rental_income, b.category, COUNT(*)
FROM books as b
JOIN issued_status as ist
ON ist.issued_book_isbn = b.isbn
Group BY 2; 

-- Task 9: List members who registered in the last 180 days
SELECT * 
FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL 120 DAY ;

INSERT INTO members(member_id, member_name, member_address, reg_date)
VALUES
('C121', 'Jackson', '852 Main St', '2025-05-01'),
('C120', 'Jaebeom', '7 Main St' , '2025-06-01');

DELETE  FROM members
WHERE member_name IN ('Jackson' , 'Jaebeom');

-- Task 10: List employees with thier branch manager's name and branch details
SELECT e1.* , e2.emp_name as manager, b.manager_id, branch_address
FROM employees as e1
JOIN branch as b
ON e1.branch_id = b.branch_id  
JOIN employees as e2
ON b.manager_id = e2.emp_id;

-- Task 11: Create a table of books with rental price above a certain threshold 7usd
CREATE TABLE books_over_seven
AS
SELECT * FROM books
WHERE rental_price > 7;

SELECT * FROM books_over_seven;

-- Retrieve the list of books not yet retured

SELECT ist.issued_book_name , ist.issued_id FROM issued_status as ist
LEFT JOIN return_status as ret
ON ist.issued_id = ret.issued_id
WHERE ret.return_id IS NULL;
 





