USE desafios_mercado_cafe_db;

SELECT estado, COUNT(*) AS total_fazendas
FROM Fazendas
GROUP BY estado
HAVING COUNT(*) > 2;