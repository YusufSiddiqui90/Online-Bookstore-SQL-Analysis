-- Create Database
CREATE DATABASE OnlineBookstore;

USE OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

 select * from Books;

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- ---------------------------------------------------------------------------------------------------------------------------------------------------

-- 1) Retrieve all books in the "Fiction" genre:

SELECT Title FROM Books 
WHERE Genre='Fiction';

-- 2) Find books published after the year 1950:

SELECT * FROM Books 
WHERE Published_year>1950;

-- 3) List all customers from the Canada:

SELECT * FROM Customers 
WHERE country='Canada';

-- 4) Show orders placed in November 2023:

SELECT * FROM Orders 
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:

SELECT SUM(stock) AS Total_Stock
From Books;


-- 6) Find the details of the most expensive book:
SELECT * FROM Books 
ORDER BY Price DESC 
LIMIT 1;


-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders 
WHERE quantity>1;



-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders 
WHERE total_amount>20;



-- 9) List all genres available in the Books table:
SELECT DISTINCT genre FROM Books;


-- 10) Find the book with the lowest stock:
SELECT * FROM Books 
ORDER BY stock 
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) As Revenue 
FROM Orders;

-- Advance Question

-- 1. Find the total number of customers registered in 5 city.
SELECT
City,
COUNT(Customer_ID) AS Total_Customers
FROM Customers
GROUP BY City
ORDER BY Total_Customers DESC LIMIT 5;

-- 2. Display books published after 2015, sorted by publication year.
SELECT
Book_ID,
Title,
Author,
Published_Year
FROM Books
WHERE Published_Year > 2015
ORDER BY Published_Year DESC;

-- 3. Find the total sales amount and average order value for each customer.
SELECT
c.Customer_ID,
c.Name,
SUM(o.Total_Amount) AS Total_Sales,
AVG(o.Total_Amount) AS Average_Order_Value
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Sales DESC;

-- 4. Identify books whose stock quantity is below 20.
SELECT
Book_ID,
Title,
Author,
Genre,
Stock
FROM Books
WHERE Stock < 20
ORDER BY Stock ASC;

-- 5. Display customer name, book title and quantity for orders where more than 2 copies were purchased.
SELECT
c.Name,
b.Title,
o.Quantity,
o.Order_Date
FROM Orders o
JOIN Customers c
ON o.Customer_ID = c.Customer_ID
JOIN Books b
ON o.Book_ID = b.Book_ID
WHERE o.Quantity > 2;

-- 6. Find the percentage contribution of each genre to the total number of books available.
SELECT
Genre,
COUNT(Book_ID) AS Total_Books,
ROUND(COUNT(Book_ID) * 100.0 /
(SELECT COUNT(*) FROM Books), 2) AS Percentage_Contribution
FROM Books
GROUP BY Genre
ORDER BY Percentage_Contribution DESC;

-- 7. Find the number of orders placed on each individual order date.
SELECT
Order_Date,
COUNT(Order_ID) AS Total_Orders
FROM Orders
GROUP BY Order_Date
ORDER BY Order_Date;

-- 8. Display the top 5 customers based on the total quantity of books purchased.
SELECT
c.Customer_ID,
c.Name,
SUM(o.Quantity) AS Total_Books_Purchased
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Books_Purchased DESC
LIMIT 5;

-- 9. Find books whose price is higher than the average price of books within their respective genre.
SELECT
b.Book_ID,
b.Title,
b.Genre,
b.Price
FROM Books b
WHERE b.Price > (
SELECT AVG(b2.Price)
FROM Books b2
WHERE b2.Genre = b.Genre
)
ORDER BY b.Genre, b.Price DESC;







