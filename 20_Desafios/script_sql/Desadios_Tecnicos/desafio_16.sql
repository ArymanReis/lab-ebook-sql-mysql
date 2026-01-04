USE desafios_mercado_cafe_db;

SELECT 
    venda_id, 
    preco_saca,
    RANK() OVER (ORDER BY preco_saca DESC) AS ranking
FROM Vendas_Historico;