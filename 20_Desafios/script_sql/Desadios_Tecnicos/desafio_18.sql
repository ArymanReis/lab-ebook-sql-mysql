USE desafios_mercado_cafe_db;

SELECT 
    lote_id, 
    data_venda, 
    preco_saca,
    LAG(preco_saca) OVER (ORDER BY data_venda) AS valor_anterior
FROM Vendas_Historico;