 -- Create Databases
 CREATE DATABASE OnlineBookstore;

 -- Import the Dataset
 
 select * from Books;
 select * from customers;
 select * from orders;


 -- Question 1 Retrieve all books in the 'Fiction' genre:

 SELECT * FROM Books
 WHERE genre = 'Fiction';

 -- Question 2 Find books published after the year 1950:

 SELECT * FROM Books
 WHERE published_year >1950;


-- Question 3 List all customers from the Canada.

SELECT * FROM customers
WHERE country = 'Canada';

-- Question 4 Show orders placed in November 2023:

  SELECT * FROM orders
  WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- Question 5 Retrieve the total stock of books available:

SELECT SUM(stOck) AS total_stock
FROM Books;

-- Question 6 Find the details of the most expensive book:

SELECT * FROM Books 
ORDER BY price DESC LIMIT 1;


-- Question 7 Show all customers who ordered more than 1 quantity of a book:

SELECT * FROM orders
WHERE quantity>1;

-- Question 8 Retrieve all orders where the total amount exceeds $20:

select * from orders
where total_amount> 20;

-- Question 9 List all genre available in the Books table.

SELECT COUNT(genre) from Books;

-- Question 10 find the books with the lowest stock:
select * from Books order by stock ASC LIMIT 1;

-- Question 11 Calculate the total revenue generated from all orders:

select SUM(total_amount) AS total_revenue
from orders

-- Advance Questions:

-- Question 1 Retrive the total nuber of books sold for each genre:

SELECT  Books.genre, SUM(orders.quantity) as Total_Books_Sold from Books join Orders
ON Books.books_id = Orders.books_id
GROUP BY Books.genre 


-- Question 2 Find the AVG price of books in the "Fantasy" genre:

SELECT genre, AVG(price) as Avg_Price
from Books
where genre= 'Fantasy'
group by genre;

-- Question 3 List Customer who have placed at least 2 orders.
 select * from customers;
 
SELECT Orders.customer_id, customers.name,count(Orders.order_id) as total_order
from orders JOIN customers
ON customers.customer_id = Orders.customer_id
group by Orders.customer_id, customers.name
having  count(Orders.order_id)>=2;

-- Question 4 Find the most frequently ordered book:

SELECT orders.books_id, Books.title, count(orders.order_id)  as total_order from Orders
join Books ON orders.books_id = Books.books_id
group by orders.books_id,Books.title
order by total_order DESC limit 1;

-- Question 5 Show the top 3 most expensive books of "Fantasy" genre:

SELECT * FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

-- Question 6 Retrive the total quantity of books sold by each author:

SELECT  Books.author, SUM(orders.quantity) as total_books_sold
from orders join Books
ON orders.books_id = Books.books_id
GROUP BY Books.author

-- Question 7 List the cities where customer who spent over $30 are located:

select DISTINCT customers.city, total_amount from orders
join customers on orders.customer_id = customers.customer_id
WHERE total_amount >30;

-- Question 8 Find the customer who spent the most of orders:

select customers.customer_id, customers.name, SUM(total_amount) AS total_spent
from customers join orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.name
ORDER BY total_spent DESC LIMIT 1;

-- Question 9 Calculate the stock remaining after fulfilling all orders.

SELECT Books.books_id, Books.title, Books.stock, COALESCE(SUM(quantity),0) AS order_quantity, 
Books.stock - COALESCE(SUM(quantity),0) AS Remaining_quantity 
from Books
LEFT join orders 
ON Books.books_id = orders.books_id
group by Books.books_id









