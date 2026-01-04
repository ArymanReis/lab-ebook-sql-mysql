USE desafios_mercado_cafe_db;

WITH Producao_Fazenda AS ( 
    SELECT fazenda_id, SUM(sacas) AS total_sacas
    FROM Lotes_Cafe
    GROUP BY fazenda_id
)
SELECT AVG(total_sacas) AS media_geral
FROM Producao_Fazenda; 
