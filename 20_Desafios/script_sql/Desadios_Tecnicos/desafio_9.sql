USE desafios_mercado_cafe_db;

SELECT 
    L.lote_id, 
    F.nome AS fazenda, 
    P.nome AS produtor
FROM Lotes_Cafe L
INNER JOIN Fazendas F 
    ON L.fazenda_id = F.fazenda_id
INNER JOIN Produtores P 
    ON F.produtor_id = P.produtor_id;