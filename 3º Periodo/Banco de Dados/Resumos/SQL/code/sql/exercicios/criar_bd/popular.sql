INSERT INTO departamento VALUES
(1, 'Desenvolvimento', 'Belo Horizonte', 'MG', 1500000.00),
(2, 'Infraestrutura',  'Belo Horizonte', 'MG',  850000.00),
(3, 'Dados e IA',      'Sao Paulo',      'SP', 1800000.00),
(4, 'Seguranca',       'Sao Paulo',      'SP', 1200000.00),
(5, 'Design',          'Rio de Janeiro', 'RJ',  450000.00),
(6, 'Financeiro',      'Belo Horizonte', 'MG',  500000.00),
(7, 'Comercial',       'Curitiba',       'PR',  600000.00),
(8, 'Pesquisa',        'Florianopolis',  'SC',  900000.00);

INSERT INTO funcionario VALUES
(1,  1, 'Fernando Lima',     'Desenvolvedor Senior', 12500.00, '2018-03-12', TRUE),
(2,  1, 'Mariana Costa',     'Desenvolvedor Pleno',   8500.00, '2020-07-21', TRUE),
(3,  1, 'Pedro Almeida',     'Desenvolvedor Junior',  4500.00, '2024-02-10', TRUE),
(4,  1, 'Lucas Ribeiro',     'Desenvolvedor Pleno',   8500.00, '2022-11-14', TRUE),
(5,  2, 'Gabriel Santos',    'Engenheiro DevOps',    11000.00, '2019-05-08', TRUE),
(6,  2, 'Ana Oliveira',      'Analista de Redes',     7000.00, '2021-09-17', TRUE),
(7,  3, 'Beatriz Souza',     'Cientista de Dados',   14500.00, '2020-01-20', TRUE),
(8,  3, 'Rafael Martins',    'Engenheiro de Dados',  12000.00, '2023-06-05', TRUE),
(9,  3, 'Juliana Ferreira',  'Analista de Dados',     7500.00, '2025-04-22', TRUE),
(10, 4, 'Bruno Carvalho',    'Analista de Seguranca', 9500.00, '2019-10-11', TRUE),
(11, 4, 'Camila Rocha',      'Engenheiro de Seguranca',13500.00,'2022-08-09', TRUE),
(12, 5, 'Isabela Mendes',    'Designer UX',          6500.00, '2021-03-15', FALSE),
(13, 5, 'Thiago Gomes',      'Designer UI',          6000.00, '2024-07-01', TRUE),
(14, 6, 'Patricia Nunes',    'Analista Financeiro',  5500.00, '2018-12-03', TRUE),
(15, 7, 'Gustavo Pereira',   'Analista Comercial',   5500.00, '2026-01-19', TRUE);

INSERT INTO cliente VALUES
(1,  'Banco Horizonte',    'Financeiro',   'Belo Horizonte', 'MG', '2018-06-15'),
(2,  'MedHealth',          'Saude',        'Sao Paulo',      'SP', '2019-02-20'),
(3,  'LogExpress',         'Logistica',    'Curitiba',       'PR', '2020-09-10'),
(4,  'EduTech Brasil',     'Educacao',     'Belo Horizonte', 'MG', '2021-03-18'),
(5,  'Mercado Digital',    'Varejo',       'Rio de Janeiro', 'RJ', '2021-11-25'),
(6,  'FinCapital',         'Financeiro',   'Sao Paulo',      'SP', '2022-04-07'),
(7,  'Hospital Vida',      'Saude',        'Belo Horizonte', 'MG', '2023-08-12'),
(8,  'Industria Atlas',    'Industria',    'Contagem',       'MG', '2024-01-19'),
(9,  'Energia Sul',        'Energia',      'Florianopolis',  'SC', '2025-06-23'),
(10, 'Conecta Telecom',    'Telecom',      'Sao Paulo',      'SP', '2026-02-09');

INSERT INTO projeto VALUES
(1,  1, 'Internet Banking',           450000.00, '2019-01-15', '2020-05-20', 'Concluido'),
(2,  1, 'Sistema Antifraude',         780000.00, '2023-02-10', '2024-08-15', 'Concluido'),
(3,  2, 'Prontuario Eletronico',      320000.00, '2020-03-05', '2021-07-30', 'Concluido'),
(4,  3, 'Rastreamento de Frota',      180000.00, '2021-06-12', '2022-04-10', 'Concluido'),
(5,  4, 'Plataforma de Ensino',       250000.00, '2022-01-17', '2023-06-25', 'Concluido'),
(6,  5, 'Plataforma E-commerce',      380000.00, '2022-09-20', '2023-12-12', 'Concluido'),
(7,  6, 'Analise de Risco com IA',    950000.00, '2024-03-11', NULL,         'Em andamento'),
(8,  6, 'API de Investimentos',       450000.00, '2025-02-03', NULL,         'Em andamento'),
(9,  7, 'Gestao Hospitalar',          520000.00, '2023-10-09', '2025-01-24', 'Concluido'),
(10, 8, 'Monitoramento Industrial',  670000.00, '2024-07-15', NULL,         'Em andamento'),
(11, 5, 'Aplicativo Marketplace',     150000.00, '2024-04-22', '2024-11-08', 'Cancelado'),
(12, 9, 'Previsao de Consumo',        890000.00, '2026-03-02', NULL,         'Em andamento');

INSERT INTO alocacao VALUES
(1,  1,  1200, 150.00, '2019-01-15'),
(1,  2,   850, 180.00, '2023-02-10'),
(1,  8,   320, 200.00, '2025-02-03'),
(2,  3,   600, 100.00, '2020-08-03'),
(2,  5,   450, 120.00, '2022-01-17'),
(3,  8,   200,  65.00, '2025-03-10'),
(4,  6,   780, 110.00, '2022-11-21'),
(5,  1,   480, 130.00, '2019-05-13'),
(5, 10,   560, 160.00, '2024-07-15'),
(6,  4,   240,  90.00, '2021-09-20'),
(7,  7,   900, 220.00, '2024-03-11'),
(7, 12,   350, 240.00, '2026-03-02'),
(8,  7,   720, 190.00, '2024-03-18'),
(10, 2,   650, 140.00, '2023-02-13'),
(13, 9,   300,  85.00, '2024-07-08');
