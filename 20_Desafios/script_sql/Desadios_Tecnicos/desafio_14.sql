USE desafios_mercado_cafe_db;

SELECT AVG(total_sacas) AS media_por_fazenda
FROM (
    SELECT fazenda_id, SUM(sacas) AS total_sacas 
    FROM Lotes_Cafe
    GROUP BY fazenda_id
) AS Tabela_Derivada; 