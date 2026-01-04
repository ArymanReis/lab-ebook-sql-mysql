USE desafios_mercado_cafe_db;

SELECT * FROM Vendas_Historico
WHERE preco_saca > (
    SELECT AVG(preco_saca)
    FROM Vendas_Historico
);