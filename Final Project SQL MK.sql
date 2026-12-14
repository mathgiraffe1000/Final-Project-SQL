/******************
*Final project SQL*
*******************/


-- What item do men buy the most of?

SELECT c.Gender, p.ProductName, COUNT(ProductName) AS count_of_item
FROM customers c
JOIN orders o USING (CustomerID)
JOIN order_details od USING (OrderID)
JOIN products p USING (ProductID)
WHERE c.Gender = "Male"
GROUP BY p.ProductName
ORDER BY count_of_item DESC;

-- What item do women buy the most of?

SELECT c.Gender, p.ProductName, COUNT(ProductName) AS count_of_item
FROM customers c
JOIN orders o USING (CustomerID)
JOIN order_details od USING (OrderID)
JOIN products p USING (ProductID)
WHERE c.Gender = "Female"
GROUP BY p.ProductName
ORDER BY count_of_item DESC;

--What item gets returned the most?
SELECT p.ProductName, COUNT(ProductName) AS count_of_item, od.ReturnDate, od.ReturnReason
FROM order_details od 
JOIN products p USING (ProductID)
GROUP BY ProductName
ORDER BY count_of_item DESC;

-- Which item is purchased the most and by what age?
SELECT c.Age, p.ProductName, COUNT(ProductName) AS count_of_item
FROM customers c
JOIN orders o USING (CustomerID)
JOIN order_details od USING (OrderID)
JOIN products p USING (ProductID)
GROUP BY c.Age
ORDER BY count_of_item DESC;

-- Which city sells the most frozen foods
SELECT ca.CategoryName, cu.City, COUNT(CategoryName) AS count
FROM categories ca
JOIN products p USING (CategoryID)
JOIN order_details od USING (ProductID)
JOIN orders o USING (OrderID)
JOIN customers cu USING (CustomerID)
GROUP BY CategoryName, City
HAVING CategoryName = "Frozen Foods"
ORDER BY count DESC;



