\c projeto_db;

DROP TABLE IF EXISTS dbanimal CASCADE;
DROP TABLE IF EXISTS dbraca CASCADE;
DROP TABLE IF EXISTS dbespecie CASCADE;
DROP TABLE IF EXISTS dbtutores CASCADE;
DROP TABLE IF EXISTS tbestado CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

CREATE TABLE tbestado (
    uf CHAR(2) PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL,
    regiao VARCHAR(20) NOT NULL
);

INSERT INTO tbestado (uf, descricao, regiao) VALUES
('AC', 'Acre', 'Norte'),
('AL', 'Alagoas', 'Nordeste'),
('AP', 'Amapá', 'Norte'),
('AM', 'Amazonas', 'Norte'),
('BA', 'Bahia', 'Nordeste'),
('CE', 'Ceará', 'Nordeste'),
('DF', 'Distrito Federal', 'Centro-Oeste'),
('ES', 'Espírito Santo', 'Sudeste'),
('GO', 'Goiás', 'Centro-Oeste'),
('MA', 'Maranhão', 'Nordeste'),
('MT', 'Mato Grosso', 'Centro-Oeste'),
('MS', 'Mato Grosso do Sul', 'Centro-Oeste'),
('MG', 'Minas Gerais', 'Sudeste'),
('PA', 'Pará', 'Norte'),
('PB', 'Paraíba', 'Nordeste'),
('PR', 'Paraná', 'Sul'),
('PE', 'Pernambuco', 'Nordeste'),
('PI', 'Piauí', 'Nordeste'),
('RJ', 'Rio de Janeiro', 'Sudeste'),
('RN', 'Rio Grande do Norte', 'Nordeste'),
('RS', 'Rio Grande do Sul', 'Sul'),
('RO', 'Rondônia', 'Norte'),
('RR', 'Roraima', 'Norte'),
('SC', 'Santa Catarina', 'Sul'),
('SP', 'São Paulo', 'Sudeste'),
('SE', 'Sergipe', 'Nordeste'),
('TO', 'Tocantins', 'Norte');

CREATE TABLE dbtutores (
    id_tutor SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(50),
    telefone1 VARCHAR(20),
    telefone2 VARCHAR(20),
    endereco TEXT,
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado CHAR(2)
);

CREATE TABLE dbespecie (
    codespecie SERIAL PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO dbespecie (descricao) VALUES
    ('Cachorro'),
    ('Gato'),
    ('Pássaro'),
    ('Coelho'),
    ('Hamster');

CREATE TABLE dbraca (
    cod_raca SERIAL PRIMARY KEY,
    iddbespecie INT REFERENCES dbespecie(codespecie) ON DELETE CASCADE,
    descricao VARCHAR(50) NOT NULL,
    UNIQUE(iddbespecie, descricao)
);

INSERT INTO dbraca (iddbespecie, descricao) VALUES
    (1, 'Vira-lata'),
    (1, 'Labrador'),
    (1, 'Golden Retriever'),
    (1, 'Poodle'),
    (1, 'Bulldog'),
    (2, 'Vira-lata'),
    (2, 'Persa'),
    (2, 'Siamês'),
    (2, 'Maine Coon');

CREATE TABLE dbanimal (
    cod_animal SERIAL PRIMARY KEY,
    iddbtutores INT REFERENCES dbtutores(id_tutor) ON DELETE CASCADE,
    nome VARCHAR(50) NOT NULL,
    iddbespecie INT REFERENCES dbespecie(codespecie) ON DELETE RESTRICT,
    iddbraca INT REFERENCES dbraca(cod_raca) ON DELETE RESTRICT,
    sexo CHAR(1) NOT NULL CHECK (sexo IN ('M', 'F')),
    dtnascimento DATE,
    cor VARCHAR(30),
    porte CHAR(1) CHECK (porte IN ('P', 'M', 'G')),
    microchip BOOLEAN DEFAULT FALSE,
    num_chip VARCHAR(30),
    castrado BOOLEAN DEFAULT FALSE,
    doencas_alergias TEXT,
    peso NUMERIC(5,2) CHECK (peso > 0),
    
    CONSTRAINT chk_chipado CHECK (
        (microchip = FALSE AND num_chip IS NULL) OR
        (microchip = TRUE AND num_chip IS NOT NULL)
    )
);