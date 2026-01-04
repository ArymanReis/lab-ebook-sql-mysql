USE desafios_mercado_cafe_db;

SELECT 
    data_venda, 
    preco_saca,
    AVG(preco_saca) OVER (
        ORDER BY data_venda
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS media_movel_3_periodos
FROM Vendas_Historico;