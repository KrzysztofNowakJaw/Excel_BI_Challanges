-- Data Analysis Challenges, No 513 
-- https://lnkd.in/p/eJBZXbac
WITH Series AS
  (SELECT generate_series(1,
                            (SELECT MAX(quantity)
                             FROM products)) AS ind),
     Ranges AS
  (SELECT product,
          1 AS Starts,
          MAX(quantity) OVER (PARTITION BY product) AS Ends
   FROM products)
SELECT Ranges.product,
       Series.Ind AS Unit
FROM Ranges
LEFT JOIN Series ON Series.Ind >= Ranges.Starts
AND Series.Ind <= Ranges.Ends