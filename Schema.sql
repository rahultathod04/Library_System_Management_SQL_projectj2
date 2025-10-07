--Library Project Management System 

--creating branch table 
DROP TABLE IF EXISTS branch;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS memebers;
DROP TABLE IF EXISTS issued_status;
DROP TABLE IF EXISTS return_status;


CREATE TABLE branch(
	branch_id VARCHAR(10) PRIMARY KEY  ,
	manager_id VARCHAR(10) ,
	branch_address VARCHAR(55) ,
	contact_no VARCHAR(10) 

);

CREATE TABLE employee(
	emp_id VARCHAR(25) PRIMARY KEY ,
	emp_name VARCHAR(25),
	position VARCHAR(25),
	salary	INT ,
	branch_id VARCHAR(25)           --FK

);

CREATE TABLE books (
	isbn  VARCHAR(20) PRIMARY KEY ,
	book_title	 VARCHAR(75),
	category VARCHAR(10)	,
	rental_price FLOAT,
	status VARCHAR(15),
	author VARCHAR(35)	,
	publisher VARCHAR(55)

);

CREATE TABLE memebers(
	member_id varchar(10) PRIMARY KEY ,	
	member_name	 varchar(25),
	member_address varchar(75),
	reg_date DATE 
);

CREATE TABLE issued_status(
	issued_id VARCHAR(10) PRIMARY KEY ,
	issued_member_id VARCHAR(10),       -- FK
	issued_book_name VARCHAR(25),
	issued_date DATE ,
	issued_book_isbn VARCHAR(75),       --FK
	issued_emp_id VARCHAR(10)          --FK

);

CREATE TABLE return_status (
	return_id VARCHAR(10)	PRIMARY KEY ,
	issued_id VARCHAR(10)	,--fk
	return_book_name VARCHAR(75)	,
	return_date DATE ,
	return_book_isbn VARCHAR(20)

);

---FOREIGN KEY


ALTER TABLE issued_status
ADD CONSTRAINT fk_memeber 
FOREIGN KEY (issued_member_id)
REFERENCES memebers(member_id );

ALTER TABLE issued_status
ADD CONSTRAINT fk_books 
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn );

ALTER TABLE issued_status
ADD CONSTRAINT fk_emp 
FOREIGN KEY (issued_emp_id)
REFERENCES employee(emp_id);

ALTER TABLE employee
ADD CONSTRAINT fk_emp_branch 
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_return_stat
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);



