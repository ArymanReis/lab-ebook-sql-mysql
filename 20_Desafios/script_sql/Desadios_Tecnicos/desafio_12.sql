USE desafios_mercado_cafe_db;

SELECT 
    nome AS nome_original, 
    UPPER(nome) AS nome_etiqueta
FROM Produtores;