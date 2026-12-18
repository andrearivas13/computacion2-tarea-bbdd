-- 1. Conteo general de pistas y clientes
SELECT COUNT(*) AS total_pistas FROM Track;
SELECT COUNT(*) AS total_clientes FROM Customer;

-- 2. Países con más de 5 clientes (GROUP BY + HAVING)
SELECT Country, COUNT(*) AS total_clientes
FROM Customer
GROUP BY Country
HAVING COUNT(*) > 5
ORDER BY total_clientes DESC;

-- 3. Álbumes con artista, género y cantidad de pistas (JOIN)
SELECT ar.Name AS artista,
       al.Title AS album,
       g.Name AS genero,
       COUNT(t.TrackId) AS num_pistas
FROM Album al
INNER JOIN Artist ar ON al.ArtistId = ar.ArtistId
LEFT JOIN Track t ON t.AlbumId = al.AlbumId
LEFT JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY ar.Name, al.Title, g.Name
ORDER BY num_pistas DESC
LIMIT 15;

-- 4. CTE + Ranking de países por facturación (Window Function)
WITH facturacion_pais AS (
    SELECT BillingCountry AS pais,
           ROUND(SUM(Total), 2) AS total_facturado
    FROM Invoice
    GROUP BY BillingCountry
)
SELECT pais,
       total_facturado,
       RANK() OVER (ORDER BY total_facturado DESC) AS ranking_ventas
FROM facturacion_pais
LIMIT 10;