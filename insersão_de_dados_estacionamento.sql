INSERT INTO vaga (numero, valor_diurno, valor_noturno) VALUES
(1, 250.00, 150.00),
(2, 250.00, 150.00),
(3, 250.00, 150.00),
(4, 250.00, 150.00),
(5, 250.00, 150.00),
(6, 250.00, 150.00),
(7, 250.00, 150.00),
(8, 250.00, 150.00),
(9, 250.00, 150.00),
(10, 250.00, 150.00);

INSERT INTO cliente (id_cliente, nome, tipo, documento, endereco, cidade, uf, cep) VALUES
(1, 'Ana Souza',           'REGULAR',  '11111111111',    'Rua das Flores, 100',    'Praia Grande', 'SP', '11700000'),
(2, 'Bruno Lima',          'REGULAR',  '22222222222',    'Av. Costa e Silva, 250', 'Praia Grande', 'SP', '11700100'),
(3, 'Tech Solutions Ltda', 'JURIDICO', '12345678000190', 'Av. Brasil, 1000',       'Praia Grande', 'SP', '11700200'),
(4, 'Diego Alves',         'AVULSO',   '44444444444',    NULL, NULL, NULL, NULL),
(5, 'Elisa Rocha',         'AVULSO',   '55555555555',    NULL, NULL, NULL, NULL);

INSERT INTO convenio (id_convenio, nome_empresa, percentual_desconto) VALUES
(1, 'Supermercado Beira Mar', 10.00);

INSERT INTO contrato
 (id_contrato, id_cliente, tipo_locacao, qtd_vagas, data_inicio, data_fim, forma_pagamento, num_parcelas, valor_total, status)
VALUES
(1, 1, 'MENSAL', 1, '2026-09-01', '2026-12-01', 'PARCELADO', 3, 750.00,  'ATIVO'),
(2, 2, 'MENSAL', 1, '2026-11-01', '2027-11-01', 'A_VISTA',   1, 1800.00, 'ATIVO'),
(3, 3, 'MENSAL', 2, '2026-10-01', '2027-01-01', 'PARCELADO', 3, 1500.00, 'ATIVO'),
(4, 3, 'EVENTO', 3, '2026-12-09', '2026-12-13', 'A_VISTA',   1, 750.00,  'ATIVO'),
(5, 2, 'MENSAL', 1, '2026-03-01', '2026-06-01', 'A_VISTA',   1, 750.00,  'ENCERRADO');

INSERT INTO contrato_vaga (id_contrato, id_vaga, periodo) VALUES
(1, 1, 'DIURNO'),
(2, 2, 'NOTURNO'),
(3, 3, 'DIURNO'),
(3, 4, 'DIURNO'),
(4, 5, 'DIURNO'),
(4, 6, 'DIURNO'),
(4, 7, 'DIURNO'),
(5, 8, 'DIURNO');

INSERT INTO pagamento (id_contrato, numero_parcela, data_vencimento, valor, data_pagamento, status) VALUES
(1, 1, '2026-09-01', 250.00,  '2026-09-01', 'PAGO'),
(1, 2, '2026-10-01', 250.00,  NULL,         'PENDENTE'),
(1, 3, '2026-11-01', 250.00,  NULL,         'PENDENTE'),
(2, 1, '2026-11-01', 1800.00, '2026-11-01', 'PAGO'),
(3, 1, '2026-10-01', 500.00,  '2026-10-01', 'PAGO'),
(3, 2, '2026-11-01', 500.00,  NULL,         'PENDENTE'),
(3, 3, '2026-12-01', 500.00,  NULL,         'PENDENTE'),
(4, 1, '2026-12-09', 750.00,  '2026-11-29', 'PAGO'),
(5, 1, '2026-03-01', 750.00,  '2026-03-01', 'PAGO');

INSERT INTO estacionamento_avulso (id_cliente, id_vaga, id_convenio, comprovante_apresentado, data_entrada, data_saida) VALUES
(4, 9,  1,    1, '2026-11-29 08:00:00', NULL),
(5, 10, NULL, 0, '2026-11-28 09:00:00', '2026-11-28 17:00:00');