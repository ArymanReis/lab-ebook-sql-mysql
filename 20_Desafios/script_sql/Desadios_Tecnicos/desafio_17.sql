USE desafios_mercado_cafe_db;

SELECT 
    data_venda, 
    preco_saca,
    DENSE_RANK() OVER (
        PARTITION BY YEAR(data_venda) 
        ORDER BY preco_saca DESC
    ) AS ranking_anual
FROM Vendas_Historico;