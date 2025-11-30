-- 1
USE LibraryManagement;
CREATE TABLE IF NOT exists `authors`
(author_id INT auto_increment PRIMARY KEY,
 author_name VARCHAR(50) NOT NULL
 );
 CREATE TABLE IF NOT exists `genres`
(genre_id INT auto_increment PRIMARY KEY,
 genre_name VARCHAR(50) NOT NULL
 );
CREATE TABLE IF NOT exists `books`
( book_id INT auto_increment PRIMARY KEY,
  title VARCHAR(250) NOT NULL,
  publication_year YEAR,
  author_id INT NOT NULL,
  genre_id INT NOT NULL,
  foreign key (author_id) references authors(author_id),
  foreign key (genre_id) references genres(genre_id)
);
 CREATE TABLE IF NOT exists `users`
(user_id INT auto_increment PRIMARY KEY,
 username VARCHAR(50) NOT NULL,
 email VARCHAR(50) NOT NULL
 );
 CREATE TABLE IF NOT exists `borrowed_books`
(borrow_id INT auto_increment PRIMARY KEY,
 book_id int NOT NULL,
 user_id INT NOT NULL,
 borrow_date DATE NOT NULL,
 return_date DATE NOT NULL,
 foreign key (book_id) references books(book_id),
 foreign key (user_id) references users(user_id)
 );
 
 -- 2
INSERT INTO authors (author_name) VALUES ('Ivan Franko'), ('Taras Shevchenko');
INSERT INTO genres (genre_name) VALUES ('лірика'), ('драма'), ('фантастика');
INSERT INTO users (username, email) VALUES ('Кеба Інна','kebainna@gmail.com'), ('Кірей Віккі','Vikki123@gmail.com');
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES ('Зів’яле листя', 1895, 1, 1), ('Назар Стодоля', 1843, 2, 2);
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (1,1,'2025-11-15', '2025-12-01'), (2,2,'2025-11-20', '2025-12-10');

-- 3 
-- order_details, orders,  products, customers, shippers, employees,suppliers,categories, 
SELECT *
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id;

-- 4.1
SELECT COUNT(*)
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id;

-- 4.2
SELECT COUNT(*)
FROM mydb.order_details as od
LEFT JOIN mydb.orders as o on o.id = od.order_id
LEFT JOIN mydb.products as pr on pr.id = od.product_id
LEFT JOIN mydb.customers as c on c.id = o.customer_id
RIGHT JOIN mydb.shippers as sh on sh.id = o.shipper_id 
RIGHT JOIN mydb.employees as em on em.employee_id = o.employee_id
RIGHT JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
RIGHT JOIN mydb.categories as cat on cat.id = pr.category_id;

/*При зміні INNER JOIN на RIGHT або LEFT JOIN кількість рядків не змінилась, оскільки дані завантажені у схему mydb, є дуже
чистими та мають повну цілісність посилань.*/

-- 4.3
SELECT *
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id
WHERE em.employee_id > 3 AND em.employee_id <= 10;

-- 4.4
SELECT cat.name, avg(quantity) as 'серед. кіл-ть товару', count(*) as 'Кількість рядків'
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id
WHERE em.employee_id > 3 AND em.employee_id <= 10
GROUP BY cat.name;

-- 4.5
SELECT cat.name, avg(quantity) as 'серед. кіл-ть товару', count(*) as 'Кількість рядків'
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id
WHERE em.employee_id > 3 AND em.employee_id <= 10
GROUP BY cat.name
HAVING avg(od.quantity) > 21;

-- 4.6
SELECT cat.name, avg(quantity) as 'серед. кіл-ть товару', count(*) as 'Кількість рядків'
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING avg(quantity) > 21
ORDER BY `Кількість рядків` desc;

-- 4.7
SELECT cat.name, avg(quantity) as 'серед. кіл-ть товару', count(*) as 'Кількість рядків'
FROM mydb.order_details as od
INNER JOIN mydb.orders as o on o.id = od.order_id
INNER JOIN mydb.products as pr on pr.id = od.product_id
INNER JOIN mydb.customers as c on c.id = o.customer_id
INNER JOIN mydb.shippers as sh on sh.id = o.shipper_id 
INNER JOIN mydb.employees as em on em.employee_id = o.employee_id
INNER JOIN mydb.suppliers as sup on sup.id = pr.supplier_id
INNER JOIN mydb.categories as cat on cat.id = pr.category_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING avg(quantity) > 21
ORDER BY `Кількість рядків` desc
LIMIT 4 OFFSET 1;
