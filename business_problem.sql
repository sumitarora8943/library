-- Business Problems

-- Level 1 – Basic SELECT & Filtering (1–10)

-- Display all records from the books table.
	SELECT * FROM books;

-- List all employee names and their positions.
	SELECT emp_name,position FROM employees;

-- Show all members who registered after 2023-01-01.
	SELECT * FROM members WHERE reg_date > '2023-01-01';

-- Retrieve all books with a rental price less than 200.
	SELECT * FROM books WHERE rental_price < 200;

-- Display all employees who work in branch 'B001'.
	SELECT * FROM employees WHERE branch_id = 'B001';

-- Show details of the book titled 'Harry Potter'.
	SELECT * FROM books WHERE LOWER(book_title) LIKE '%harry potter%';

-- List all employees with a salary greater than 50,000.
	SELECT * FROM employees WHERE salary > 50000;

-- Find all books in the category 'Fiction'.
	SELECT * FROM books WHERE LOWER(category)='fiction';

-- Display the names and contact numbers of all branches.
	SELECT branch_id,branch_address,contact_no FROM branch;
	

-- Show all books where the status is 'available'.
	SELECT * FROM books WHERE LOWER(status) = 'yes';

-- Level 2 – Sorting & Aliases (11–15)

-- Display all books sorted by rental price in descending order.
	SELECT * FROM books ORDER BY rental_price DESC;

-- List employees sorted alphabetically by their names.
	SELECT * FROM employees ORDER BY emp_name;

-- Retrieve members ordered by registration date (latest first).
	SELECT * FROM members ORDER BY reg_date DESC;

-- Show all books ordered by category and then by title.
	SELECT * FROM books ORDER BY category,book_title;

-- List branches ordered by their address alphabetically.
	SELECT * FROM branch ORDER BY branch_address;

-- Level 3 – Using WHERE, LIKE, BETWEEN, IN (16–20)

-- Find all books whose author name starts with 'J'.
	SELECT * FROM books WHERE LOWER(author) LIKE 'j%';

-- List employees whose position is either 'Manager' or 'Clerk'.
	SELECT * FROM employees WHERE LOWER(position) = 'clerk' OR LOWER(position) = 'manager' ;
	SELECT * FROM employees WHERE LOWER(position) IN ('clerk','manager') ;
	

-- Show books with rental price between 100 and 300.
	SELECT * FROM books WHERE rental_price BETWEEN 100 AND 300;

-- Retrieve all members whose address contains 'Pine'.
	SELECT * FROM members WHERE LOWER(member_address) LIKE '%pine%';

-- Display all books published by 'Penguin' or 'HarperCollins'.
	SELECT * FROM books WHERE LOWER(publisher) LIKE '%penguin%' OR LOWER(publisher) LIKE '%harpercollins%';

-- Level 4 – JOIN Operations (21–30)

-- Show all issued books along with member names (issue_status + members).
	SELECT * FROM issue_status;
	SELECT * FROM members;
	SELECT 
		i.issued_book_name , 
		m.member_name
	FROM issue_status i
	JOIN members m
	ON (m.member_id=i.issued_member_id)

-- Display all issued books along with the employee name who issued them (issue_status + employees).
	SELECT 
		i.issued_book_name,
		e.emp_name
	FROM issue_status i
	JOIN employees e
	ON (i.issued_emp_id = e.emp_id)

-- Show employee names along with their branch address
	SELECT 
	e.emp_name,
	b.branch_address
	FROM employees e
	JOIN branch b
	ON (e.branch_id = b.branch_id)
-- List all issued books with their ISBN and corresponding branch name
	SELECT 
		i.issued_book_name,
		bo.isbn,
		b.branch_address
		FROM issue_status i
		JOIN books bo
		ON (i.issued_book_name = bo.book_title)
		JOIN employees e
		ON (i.issued_emp_id = e.emp_id)
		JOIN branch b
		ON (e.branch_id = b.branch_id)

-- Display all return records with the corresponding member name.
	SELECT
		r.return_id,
		i.issued_book_name,
		m.member_name
	FROM return_status r
	JOIN issue_status i
	ON (i.issued_id = r.issued_id)
	JOIN members m
	ON (i.issued_member_id = m.member_id)

-- Show members and the books they have issued (book title, issue date, member name).
	SELECT 
		m.member_id,
		m.member_name,
		m.member_address,
		bks.book_title,
		i.issued_date
	FROM members m
	JOIN issue_status i
	ON (m.member_id = i.issued_member_id)
	JOIN books bks
	ON(i.issued_book_isbn = bks.isbn)

-- Display the total number of books issued per branch
	SELECT 
		b.branch_id,
		COUNT(i.issued_id) as total_books
	FROM branch b
	JOIN employees e
	ON (e.branch_id = b.branch_id)
	JOIN issue_status i
	ON (i.issued_emp_id = e.emp_id)
	GROUP BY b.branch_id
	ORDER BY total_books DESC;

-- Find all issued books that have not yet been returned 
	SELECT 
		i.issued_id,
		i.issued_book_name
	FROM issue_status i
	LEFT JOIN return_status r
	ON (i.issued_id = r.issued_id)
	WHERE r.return_id IS NULL

-- Show all returned books with their return and issue dates.
	SELECT 
		i.issued_book_name,
		i.issued_date,
		r.return_date
	FROM return_status r
	JOIN issue_status i
	ON (r.issued_id = i.issued_id)

-- List all employees who have issued at least two book.
	SELECT 
		e.emp_id,
		e.emp_name,
		COUNT(i.issued_id) as count_books
	FROM employees e
	JOIN issue_status i
	ON (e.emp_id = i.issued_emp_id)
	GROUP BY e.emp_id
	HAVING COUNT(i.issued_id)>1;

-- Level 5 – Aggregation & GROUP BY (31–40)

-- Count total number of books available in the library.
	SELECT COUNT(isbn) AS total_books_available FROM books WHERE status ='yes'


-- Count how many books are issued in total.
	SELECT COUNT(*) as books_issued FROM issue_status;

-- Count the number of books issued by each employee.
	SELECT 
		e.emp_id,
		e.emp_name,
		COUNT(i.issued_id)
	FROM employees e
	JOIN issue_status i
	ON (i.issued_emp_id = e.emp_id)
	GROUP BY e.emp_id
	
-- Find the total number of members registered.
	SELECT COUNT(*) AS member_registerd FROM members;

-- Count how many books each member has issued.

	SELECT 
		m.member_id,
		m.member_name,
		COUNT(i.issued_id) as total_books
	FROM members m
	JOIN issue_status i
	ON (i.issued_member_id= m.member_id)
	GROUP BY m.member_id

-- Show total salary per branch.
	SELECT
		b.branch_id,
		SUM(e.salary) as total_salary
	FROM branch b
	JOIN employees e
	ON (e.branch_id = b.branch_id)
	GROUP BY b.branch_id;

-- Find the highest and lowest rental price among all books.
	SELECT MIN(rental_price),max(rental_price) FROM books
	

-- Display the number of employees working in each branch.

	SELECT 
		b.branch_id,
		COUNT(e.emp_id)
	FROM branch b
	JOIN employees e
	ON (e.branch_id = b.branch_id)
	GROUP BY b.branch_id

-- Show the average rental price of books in each category.
	SELECT category, ROUND(AVG(rental_price)::numeric,2) from books GROUP BY category

-- Find how many books have been returned per day.
	SELECT return_date,COUNT(return_id) AS books_returned FROM return_status GROUP BY return_date ORDER BY books_returned DESC

-- Level 6 – Subqueries & Advanced Filtering (41–45)

-- Find books that have never been issued.
	SELECT
		b.isbn,
		b.book_title
	FROM books b
	LEFT JOIN issue_status i
	ON (b.isbn = i.issued_book_isbn)
	WHERE i.issued_book_isbn IS NULL;

