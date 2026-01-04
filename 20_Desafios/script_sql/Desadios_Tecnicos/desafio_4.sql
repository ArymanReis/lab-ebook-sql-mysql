USE desafios_mercado_cafe_db;

SELECT SUM(sacas) AS total_sacas_2023
FROM Lotes_Cafe
WHERE safra = 2023;