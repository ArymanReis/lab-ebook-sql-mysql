USE desafios_mercado_cafe_db;

SELECT 
    lote_id, 
    pontuacao_sca,
    CASE
        WHEN pontuacao_sca > 85 THEN 'Super Especial'
        WHEN pontuacao_sca >= 80 THEN 'Especial'
        ELSE 'Comercial'
    END AS categoria
FROM Lotes_Cafe;