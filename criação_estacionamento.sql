DROP DATABASE IF EXISTS bd_estacionamento;
CREATE DATABASE bd_estacionamento;
USE bd_estacionamento;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT,
    nome       VARCHAR(120) NOT NULL,
    tipo       VARCHAR(10)  NOT NULL,
    documento  VARCHAR(14)  NOT NULL,
    endereco   VARCHAR(150),
    cidade     VARCHAR(80),
    uf         VARCHAR(2),
    cep        VARCHAR(8),
    PRIMARY KEY (id_cliente)
);

CREATE TABLE convenio (
    id_convenio         INT AUTO_INCREMENT,
    nome_empresa        VARCHAR(120) NOT NULL,
    percentual_desconto DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_convenio)
);

CREATE TABLE vaga (
    id_vaga       INT AUTO_INCREMENT,
    numero        SMALLINT      NOT NULL,
    valor_diurno  DECIMAL(10,2) NOT NULL,
    valor_noturno DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_vaga)
);

CREATE TABLE historico_precos (
    id_historico   INT AUTO_INCREMENT,
    id_vaga        INT           NOT NULL,
    periodo        VARCHAR(7)    NOT NULL,
    data_alteracao DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    preco_antigo   DECIMAL(10,2) NOT NULL,
    preco_novo     DECIMAL(10,2) NOT NULL,
    usuario        VARCHAR(100)  NOT NULL,
    PRIMARY KEY (id_historico),
    FOREIGN KEY (id_vaga) REFERENCES vaga (id_vaga)
);

CREATE TABLE contrato (
    id_contrato     INT AUTO_INCREMENT,
    id_cliente      INT           NOT NULL,
    tipo_locacao    VARCHAR(10)   NOT NULL DEFAULT 'MENSAL',
    qtd_vagas       SMALLINT      NOT NULL,
    data_inicio     DATE          NOT NULL,
    data_fim        DATE          NOT NULL,
    forma_pagamento VARCHAR(10)   NOT NULL,
    num_parcelas    SMALLINT      NOT NULL DEFAULT 1,
    valor_total     DECIMAL(10,2) NOT NULL,
    status          VARCHAR(10)   NOT NULL DEFAULT 'ATIVO',
    PRIMARY KEY (id_contrato),
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

CREATE TABLE contrato_vaga (
    id_contrato INT        NOT NULL,
    id_vaga     INT        NOT NULL,
    periodo     VARCHAR(7) NOT NULL,
    PRIMARY KEY (id_contrato, id_vaga, periodo),
    FOREIGN KEY (id_contrato) REFERENCES contrato (id_contrato)
        ON DELETE CASCADE,
    FOREIGN KEY (id_vaga) REFERENCES vaga (id_vaga)
);

CREATE TABLE pagamento (
    id_pagamento    INT AUTO_INCREMENT,
    id_contrato     INT           NOT NULL,
    numero_parcela  SMALLINT      NOT NULL,
    data_vencimento DATE          NOT NULL,
    valor           DECIMAL(10,2) NOT NULL,
    data_pagamento  DATE,
    status          VARCHAR(10)   NOT NULL DEFAULT 'PENDENTE',
    PRIMARY KEY (id_pagamento),
    FOREIGN KEY (id_contrato) REFERENCES contrato (id_contrato)
);

CREATE TABLE estacionamento_avulso (
    id_registro             INT AUTO_INCREMENT,
    id_cliente              INT        NOT NULL,
    id_vaga                 INT        NOT NULL,
    id_convenio             INT,
    comprovante_apresentado TINYINT(1) NOT NULL DEFAULT 0,
    data_entrada            DATETIME   NOT NULL,
    data_saida              DATETIME,
    PRIMARY KEY (id_registro),
    FOREIGN KEY (id_cliente)  REFERENCES cliente (id_cliente),
    FOREIGN KEY (id_vaga)     REFERENCES vaga (id_vaga),
    FOREIGN KEY (id_convenio) REFERENCES convenio (id_convenio)
);

CREATE TABLE contratos_finalizados (
    id_contrato     INT           NOT NULL,
    id_cliente      INT           NOT NULL,
    tipo_locacao    VARCHAR(10)   NOT NULL,
    qtd_vagas       SMALLINT      NOT NULL,
    data_inicio     DATE          NOT NULL,
    data_fim        DATE          NOT NULL,
    forma_pagamento VARCHAR(10)   NOT NULL,
    num_parcelas    SMALLINT      NOT NULL,
    valor_total     DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_contrato)
);
