USE desafios_mercado_cafe_db;

SELECT 
    lote_id, 
    data_venda, 
    preco_saca,
    LEAD(preco_saca) OVER (ORDER BY data_venda) AS proximo_valor
FROM Vendas_Historico;