USE desafios_mercado_cafe_db;

SELECT 
    MIN(preco_saca) AS menor_preco, 
    MAX(preco_saca) AS maior_preco,
    AVG(preco_saca) AS media_preco 
FROM Vendas_Historico;