CREATE TABLE departamento (
    id_departamento INTEGER PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    cidade VARCHAR(60) NOT NULL,
    estado CHAR(2) NOT NULL,
    orcamento_anual NUMERIC(12,2) NOT NULL,
    CHECK (orcamento_anual > 0)
);

CREATE TABLE funcionario (
    id_funcionario INTEGER PRIMARY KEY,
    id_departamento INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(80) NOT NULL,
    salario NUMERIC(10,2) NOT NULL,
    data_admissao DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE NOT NULL,

    FOREIGN KEY (id_departamento)
        REFERENCES departamento(id_departamento),

    CHECK (salario > 0)
);

CREATE TABLE cliente (
    id_cliente INTEGER PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    segmento VARCHAR(60) NOT NULL,
    cidade VARCHAR(60) NOT NULL,
    estado CHAR(2) NOT NULL,
    data_cadastro DATE NOT NULL
);

CREATE TABLE projeto (
    id_projeto INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    orcamento NUMERIC(12,2) NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    CHECK (orcamento > 0),

    CHECK (data_fim >= data_inicio),

    CHECK (status IN (
        'Concluido',
        'Em andamento',
        'Cancelado'
    ))
);

CREATE TABLE alocacao (
    id_funcionario INTEGER,
    id_projeto INTEGER,
    horas_trabalhadas INTEGER NOT NULL,
    valor_hora NUMERIC(8,2) NOT NULL,
    data_alocacao DATE NOT NULL,

    PRIMARY KEY (id_funcionario, id_projeto),

    FOREIGN KEY (id_funcionario)
        REFERENCES funcionario(id_funcionario),

    FOREIGN KEY (id_projeto)
        REFERENCES projeto(id_projeto),

    CHECK (horas_trabalhadas >= 0),
    CHECK (valor_hora > 0)
);
