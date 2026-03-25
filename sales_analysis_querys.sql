-- Ventas totales: 
SELECT SUM(Sales) AS total_ventas
FROM Superstore_sales_dataset;

-- Clientes con profit positivo (clientes que no generaron perdidas):
SELECT "Customer Name", SUM(Profit) AS total_profit 
FROM Superstore_sales_dataset 
GROUP BY "Customer Name" 
HAVING total_profit > 0
ORDER BY total_profit  DESC
LIMIT 10;

-- Top 3 meses con más ventas:
SELECT 
    strftime('%Y-%m', 
        substr("Order Date", 7, 4) || '-' || 
        substr("Order Date", 4, 2) || '-' || 
        substr("Order Date", 1, 2)
    ) AS mes,
    SUM(Sales_clean ) AS total_ventas
FROM superstore_sales_dataset
WHERE "Order Date" IS NOT NULL
GROUP BY mes
HAVING mes IS NOT NULL
ORDER BY mes DESC
LIMIT 3;

-- Meses con más ventas ordenados cronologicamente:
SELECT 
    strftime('%Y-%m', 
        substr("Order Date", 7, 4) || '-' || 
        substr("Order Date", 4, 2) || '-' || 
        substr("Order Date", 1, 2)
    ) AS mes,
    SUM(Sales_clean ) AS total_ventas
FROM superstore_sales_dataset
WHERE "Order Date" IS NOT NULL
GROUP BY mes
HAVING mes IS NOT NULL
ORDER BY mes;