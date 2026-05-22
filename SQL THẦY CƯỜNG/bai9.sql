CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(255)
);


SELECT 
    st.StoreName,
    SUM(s.TotalAmount) AS TotalRevenue
FROM Stores st
JOIN Sales s ON st.StoreID = s.StoreID
WHERE s.SaleDate >= DATEADD(qq, DATEDIFF(qq, 0, GETDATE()), 0) 
  AND s.SaleDate < DATEADD(qq, DATEDIFF(qq, 0, GETDATE()) + 1, 0)
GROUP BY st.StoreID, st.StoreName
ORDER BY TotalRevenue DESC
LIMIT 3;

WITH StoreSales AS (
    SELECT 
        sd.ProductID,
        p.ProductName, 
        SUM(sd.Quantity * sd.UnitPrice) AS ProductRevenue
    FROM SalesDetails sd
    JOIN Sales s ON sd.SaleID = s.SaleID
    LEFT JOIN Products p ON sd.ProductID = p.ProductID 
    WHERE s.StoreID = 5
      AND s.SaleDate >= DATEADD(yy, DATEDIFF(yy, 0, GETDATE()) - 1, 0)
      AND s.SaleDate < DATEADD(yy, DATEDIFF(yy, 0, GETDATE()), 0)
    GROUP BY sd.ProductID, p.ProductName
)
SELECT 
    ProductID,
    ProductName,
    ProductRevenue,
    CAST((ProductRevenue * 100.0 / SUM(ProductRevenue) OVER()) AS DECIMAL(5,2)) AS ContributionPercentage
FROM StoreSales
ORDER BY ContributionPercentage DESC;

SELECT 
    c.CustomerID,
    c.CustomerName,
    COUNT(s.SaleID) AS TotalOrders,
    SUM(s.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Sales s ON c.CustomerID = s.CustomerID
WHERE s.SaleDate >= '2024-01-01' AND s.SaleDate < '2025-01-01'
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(s.TotalAmount) > 10000
ORDER BY TotalSpent DESC;