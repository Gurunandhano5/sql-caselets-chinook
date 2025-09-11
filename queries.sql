-- Q1: Top 5 customers by total spend
SELECT c.CustomerId, c.FirstName || ' ' || c.LastName AS Customer, c.Country,
       ROUND(SUM(i.Total),2) AS TotalSpend
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
ORDER BY TotalSpend DESC
LIMIT 5;
-- Q2: Average order value (AOV) by country
SELECT c.Country, ROUND(AVG(i.Total),2) AS AOV
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY c.Country
ORDER BY AOV DESC;
-- Q3: Monthly sales trend (YYYY-MM)
SELECT strftime('%Y-%m', i.InvoiceDate) AS YearMonth,
       ROUND(SUM(i.Total),2) AS Revenue
FROM Invoice i
GROUP BY YearMonth
ORDER BY YearMonth;
-- Q4: Genre contribution (% of total sales)
WITH rev AS (
  SELECT g.Name AS Genre, SUM(il.UnitPrice*il.Quantity) AS Revenue
  FROM InvoiceLine il
  JOIN Track t ON t.TrackId = il.TrackId
  JOIN Genre g ON g.GenreId = t.GenreId
  GROUP BY g.Name
), total AS (
  SELECT SUM(Revenue) AS Tot FROM rev
)
SELECT Genre,
       ROUND(100.0*Revenue/(SELECT Tot FROM total),2) AS PctOfTotal
FROM rev
ORDER BY PctOfTotal DESC;
-- Q5: Top artists by tracks sold
SELECT ar.Name AS Artist, SUM(il.Quantity) AS Units
FROM InvoiceLine il
JOIN Track t ON t.TrackId = il.TrackId
JOIN Album al ON al.AlbumId = t.AlbumId
JOIN Artist ar ON ar.ArtistId = al.ArtistId
GROUP BY ar.Name
ORDER BY Units DESC
LIMIT 10;
-- Q6: Customers with > 10 orders (HAVING)
SELECT c.CustomerId, c.FirstName || ' ' || c.LastName AS Customer,
       COUNT(i.InvoiceId) AS Orders
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
HAVING COUNT(i.InvoiceId) > 10
ORDER BY Orders DESC;
-- Q7: High-Value Orders (> $15)
SELECT i.InvoiceId, i.InvoiceDate, c.FirstName || ' ' || c.LastName AS Customer, i.Total
FROM Invoice i
JOIN Customer c ON c.CustomerId = i.CustomerId
WHERE i.Total > 15
ORDER BY i.Total DESC;
-- Q8: Reorder candidates: tracks selling > average units
WITH unit_sold AS (
  SELECT t.TrackId, t.Name, SUM(il.Quantity) AS Units
  FROM InvoiceLine il
  JOIN Track t ON t.TrackId = il.TrackId
  GROUP BY t.TrackId
), avg_u AS (
  SELECT AVG(Units) AS avg_units FROM unit_sold
)
SELECT Name, Units
FROM unit_sold
WHERE Units > (SELECT avg_units FROM avg_u)
ORDER BY Units DESC;
-- Q9: Salesperson leaderboard by revenue (Employee supports)
SELECT e.EmployeeId, e.FirstName || ' ' || e.LastName AS SalesAgent,
       ROUND(SUM(i.Total),2) AS Revenue
FROM Employee e
JOIN Customer c ON c.SupportRepId = e.EmployeeId
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY e.EmployeeId
ORDER BY Revenue DESC;
-- Q10: New vs Returning customers per year (proxy)
WITH first_year AS (
  SELECT c.CustomerId, MIN(strftime('%Y', i.InvoiceDate)) AS FirstYear
  FROM Customer c
  JOIN Invoice i ON i.CustomerId = c.CustomerId
  GROUP BY c.CustomerId
)
SELECT strftime('%Y', i.InvoiceDate) AS Year,
       SUM(CASE WHEN fy.FirstYear = strftime('%Y', i.InvoiceDate) THEN 1 ELSE 0 END) AS NewCust,
       COUNT(DISTINCT i.CustomerId) - SUM(CASE WHEN fy.FirstYear = strftime('%Y', i.InvoiceDate) THEN 1 ELSE 0 END) AS ReturningCust
FROM Invoice i
JOIN first_year fy ON fy.CustomerId = i.CustomerId
GROUP BY Year
ORDER BY Year;
-- Q11: Countries with revenue above overall average
WITH country_rev AS (
  SELECT c.Country, SUM(i.Total) AS Revenue
  FROM Customer c
  JOIN Invoice i ON i.CustomerId = c.CustomerId
  GROUP BY c.Country
), avg_rev AS (
  SELECT AVG(Revenue) AS avg_rev FROM country_rev
)
SELECT Country, ROUND(Revenue,2) AS Revenue
FROM country_rev
WHERE Revenue > (SELECT avg_rev FROM avg_rev)
ORDER BY Revenue DESC;
-- Q12: Basket size (avg lines per invoice)
SELECT ROUND(AVG(cnt),2) AS AvgLinesPerInvoice
FROM (
  SELECT InvoiceId, COUNT(*) AS cnt
  FROM InvoiceLine
  GROUP BY InvoiceId
);


