USE desafios_mercado_cafe_db;

-- ATENÇÃO: Execute este script apenas uma vez para carregar os dados!
-- Se precisar recomeçar, apague o banco e crie novamente.

-- 1. Inserindo Variedades
INSERT INTO Variedades (nome, descricao) VALUES 
('Arábica', 'Grão nobre, doçura e acidez equilibrada'),
('Robusta', 'Mais cafeína, corpo intenso e amargor'),
('Bourbon Amarelo', 'Notas cítricas e corpo suave'),
('Catuaí Vermelho', 'Doçura acentuada, muito comum no Brasil');

-- 2. Inserindo Produtores
INSERT INTO Produtores (nome, cpf, data_nascimento, cidade_natal, telefone) VALUES 
('Carlos Mendes', '111.222.333-44', '1960-05-15', 'Ouro Fino', '(35) 99999-1111'),
('Ana Paula Souza', '222.333.444-55', '1985-11-20', 'Manhuaçu', '(33) 98888-2222'),
('Roberto Almeida', '333.444.555-66', '1978-03-10', 'Franca', NULL), -- Telefone NULL para teste
('Julia Pereira', '444.555.666-77', '1992-07-25', 'Venda Nova', '(28) 97777-3333'),
('Pedro Santos', '555.666.777-88', '1955-12-05', 'Patrocínio', '(34) 96666-4444');

-- 3. Inserindo Fazendas
INSERT INTO Fazendas (nome, cidade, estado, altitude, produtor_id) VALUES 
('Fazenda Santa Inês', 'Carmo de Minas', 'MG', 1100.00, 1),
('Sítio da Serra', 'Manhumirim', 'MG', 950.50, 2),
('Fazenda Ouro Verde', 'Alta Mogiana', 'SP', 1050.00, 3),
('Recanto das Montanhas', 'Pedra Azul', 'ES', 1200.00, 4),
('Estância Velha', 'Cerrado Mineiro', 'MG', 900.00, 5);

-- 4. Inserindo Lotes de Café
INSERT INTO Lotes_Cafe (safra, pontuacao_sca, sacas, tipo_processamento, fazenda_id, variedade_id) VALUES 
(2023, 88.5, 100, 'Natural', 1, 3), -- Bourbon de MG (Carlos)
(2023, 82.0, 200, 'Cereja Descascado', 2, 1), -- Arábica de MG (Ana)
(2023, 79.5, 350, 'Natural', 3, 2), -- Robusta de SP (Roberto)
(2024, 91.0, 50, 'Honey', 4, 1), -- Arábica TOP do ES (Julia)
(2022, 84.0, 120, 'Lavado', 1, 1), -- Safra antiga do Carlos
(2024, 86.5, 80, 'Natural', 5, 4); -- Catuaí de MG (Pedro)

-- 5. Inserindo Histórico de Vendas
INSERT INTO Vendas_Historico (lote_id, data_venda, preco_saca, total_sacas_vendidas, cliente_comprador) VALUES 
(1, '2023-08-10', 1200.00, 50, 'Cafeteria A'),
(1, '2023-09-15', 1250.00, 30, 'Exportadora X'),
(2, '2023-07-20', 900.00, 100, 'Indústria B'),
(3, '2023-08-05', 600.00, 350, 'Indústria B'),
(4, '2024-02-10', 2500.00, 20, 'Cafeteria Gourmet Z'), -- Venda cara
(4, '2024-03-01', 2600.00, 10, 'Exportadora X'),
(5, '2022-11-20', 1100.00, 120, 'Exportadora Y'),
(6, '2024-01-15', 1300.00, 80, 'Cafeteria A');
