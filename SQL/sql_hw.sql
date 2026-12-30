-- 1. หายอดขายรายปี
SELECT 
	strftime('%Y', InvoiceDate) AS Year,
	sum(Total) AS Year_Rev
FROM 
	invoices
GROUP BY 1;

-- 2. หาจำนวน transaction และยอดขายรวมที่ employee แต่ละคนทำได้
SELECT 
	emp.FirstName || ' ' || emp.LastName AS Employee_FullName,
	count(inv.total) AS Trans_Number,
	sum(inv.total) AS Trans_Rev
FROM 
	employees AS emp
JOIN customers AS cus ON emp.EmployeeId = cus.SupportRepId
JOIN invoices AS inv ON cus.CustomerId = inv.CustomerId
GROUP BY 1;

-- 3. 5 อันดับศิลปินที่ทำยอดขายสูงสุด
SELECT 
	art.name AS Art_Name,
	sum(inv_item.UnitPrice) AS Art_Rev
FROM 
	artists AS art
JOIN albums AS alb ON art.ArtistId = alb.ArtistId
JOIN tracks AS tra ON alb.AlbumId = tra.AlbumId
JOIN invoice_items AS inv_item 
	ON tra.TrackId = inv_item.TrackId
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- 4. จำนวนของเพลงที่ขายได้ในทวีปอเมริกาใต้ (Argentina, Brazil, Chile) แยกตาม Genre และเรียงจากมากไปน้อย
SELECT
	inv.BillingCountry AS Customer_Country,
	gen.Name AS Genre,
	count(inv_item.TrackId) AS Sales
FROM
	invoices AS inv
LEFT JOIN invoice_items AS inv_item ON inv_item.InvoiceId = inv.InvoiceId
LEFT JOIN tracks AS tra ON inv_item.TrackId = tra.TrackId
LEFT JOIN genres AS gen ON tra.GenreId = gen.GenreId
WHERE Customer_Country IN ('Argentina','Brazil','Chile')
GROUP BY 1,2
ORDER By 3 DESC

-- 5. 5 อันดับอัลบั้มที่ใช้เวลาสั้นที่สุด แต่มีเพลงในอัลบั้มอย่างน้อย 3 เพลง
SELECT
	alb.Title AS Album_Name,
	round(sum(tra.Milliseconds)/(1000.0),2) AS Album_Time_sec,
	count(tra.AlbumId) AS Song_Number
FROM albums AS alb
JOIN tracks AS tra ON alb.AlbumId = tra.AlbumId
GROUP BY 1
HAVING Song_Number >= 3
ORDER BY 2 
LIMIT 5
