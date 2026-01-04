USE desafios_mercado_cafe_db;

SELECT 
    V.nome AS variedade, 
    L.lote_id
FROM Variedades V
LEFT JOIN Lotes_Cafe L 
    ON V.variedade_id = L.variedade_id;