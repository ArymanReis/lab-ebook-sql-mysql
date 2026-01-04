USE desafios_mercado_cafe_db;

SELECT 
    F.nome AS nome_fazenda, 
    P.nome AS nome_produtor
FROM Fazendas F
INNER JOIN Produtores P 
    ON F.produtor_id = P.produtor_id;