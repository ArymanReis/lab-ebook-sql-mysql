CREATE DATABASE desafios_mercado_cafe_db;

USE desafios_mercado_cafe_db;

-- 1. Tabela de Variedades (O Catálogo de Grãos)
CREATE TABLE Variedades (
    variedade_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL, -- Ex: Arábica, Bourbon Amarelo
    descricao VARCHAR(255)     -- Notas sensoriais (ex: "Notas de chocolate")
);

-- 2. Tabela de Produtores (Os Donos das Fazendas)
CREATE TABLE Produtores (
    produtor_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE,        -- CPF não pode repetir
    data_nascimento DATE,          -- Para desafios de idade/geração
    cidade_natal VARCHAR(100),
    telefone VARCHAR(20)
);

-- 3. Tabela de Fazendas
CREATE TABLE Fazendas (
    fazenda_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100),
    estado CHAR(2),          -- Usaremos siglas: MG, ES, SP...
    altitude DECIMAL(6, 2),  -- Importante para qualidade (ex: 1250.50 metros)
    produtor_id INT,         -- AQUI está o segredo!
    FOREIGN KEY (produtor_id) REFERENCES Produtores(produtor_id)
);

-- 4. Tabela de Lotes (A Colheita)
CREATE TABLE Lotes_Cafe (
    lote_id INT AUTO_INCREMENT PRIMARY KEY,
    safra INT,                      -- Ex: 2024
    pontuacao_sca DECIMAL(4, 2),    -- Nota de qualidade (ex: 85.50)
    sacas INT,                      -- Quantidade de sacas produzidas
    tipo_processamento VARCHAR(50), -- Ex: 'Natural', 'Cereja Descascado'
    fazenda_id INT,                 -- FK 1: De onde veio?
    variedade_id INT,               -- FK 2: Qual grão é?
    FOREIGN KEY (fazenda_id) REFERENCES Fazendas(fazenda_id),
    FOREIGN KEY (variedade_id) REFERENCES Variedades(variedade_id)
);

-- 5. Tabela de Vendas (O Fluxo de Caixa)
CREATE TABLE Vendas_Historico (
    venda_id INT AUTO_INCREMENT PRIMARY KEY,
    lote_id INT,                    -- FK: O que foi vendido?
    data_venda DATE,                -- Quando? (Essencial para séries temporais)
    preco_saca DECIMAL(10, 2),      -- Por quanto?
    total_sacas_vendidas INT,       -- Quantas?
    cliente_comprador VARCHAR(100), -- Quem comprou? (Ex: Cafeterias, Exportadores)
    FOREIGN KEY (lote_id) REFERENCES Lotes_Cafe(lote_id)
);