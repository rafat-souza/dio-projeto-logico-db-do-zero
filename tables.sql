CREATE SCHEMA IF NOT EXISTS db_oficina;
USE db_oficina;
CREATE TABLE tbl_cliente (
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    nomeCliente VARCHAR(100) NOT NULL,
    telefone CHAR(11),
    endereco VARCHAR(255),
    cpf CHAR(11) UNIQUE,
    cnpj CHAR(14) UNIQUE
);
desc tbl_cliente;

CREATE TABLE tbl_veiculo (
    idveiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa CHAR(7) UNIQUE NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano YEAR,
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(idCliente)
);
desc tbl_veiculo;

CREATE TABLE tbl_mecanico (
    idMecanico INT PRIMARY KEY AUTO_INCREMENT,
    nomeMecanicos VARCHAR(45) NOT NULL,
    especialidade VARCHAR(50),
    salario DECIMAL(10, 2)
);
ALTER TABLE tbl_mecanico DROP COLUMN especialidade;

CREATE TABLE tbl_servico (
    idServico INT PRIMARY KEY AUTO_INCREMENT,
    tipoServico ENUM(
        'Revisão Periódica',
        'Troca de Óleo e Filtros',
        'Manutenção de Freios',
        'Manutenção de Suspensão',
        'Troca de Pneus',
        'Alinhamento e Balanceamento',
        'Serviços Elétricos',
        'Funilaria e Pintura',
        'Diagnóstico e Reparo Motor',
        'Outros'
    ) NOT NULL,
    valorMaoDeObra DECIMAL(10, 2) NOT NULL,
    dataInicio DATE NOT NULL,
    dataFim DATE,
    veiculo_id INT NOT NULL,
    cliente_id INT NOT NULL,
    FOREIGN KEY (veiculo_id) REFERENCES tbl_veiculo(idVeiculo),
    FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(idCliente)
);

CREATE TABLE tbl_peca (
    idPeca INT PRIMARY KEY AUTO_INCREMENT,
    nomePeca VARCHAR(45) NOT NULL,
    descricao VARCHAR(255),
    precoUnitario DECIMAL(10, 2) NOT NULL,
    quantidadeEstoque INT NOT NULL DEFAULT 0
);

CREATE TABLE tbl_servico_mecanico (
    servico_id INT NOT NULL,
    mecanico_id INT NOT NULL,
    PRIMARY KEY (servico_id, mecanico_id), 
    FOREIGN KEY (servico_id) REFERENCES tbl_servico(idServico),
    FOREIGN KEY (mecanico_id) REFERENCES tbl_mecanico(idMecanico)
);

CREATE TABLE tbl_servico_peca (
    servico_id INT NOT NULL,
    peca_id INT NOT NULL,
    quantidadeUtilizada INT NOT NULL, 
    PRIMARY KEY (servico_id, peca_id), 
    FOREIGN KEY (servico_id) REFERENCES tbl_servico(idServico),
    FOREIGN KEY (peca_id) REFERENCES tbl_peca(idPeca)
);

CREATE TABLE tbl_especialidade (
    idEspecialidade INT PRIMARY KEY AUTO_INCREMENT,
    nomeEspecialidade VARCHAR(50) UNIQUE NOT NULL
);
desc tbl_especialidade;

CREATE TABLE tbl_mecanico_especialidade (
    mecanico_id INT NOT NULL,
    especialidade_id INT NOT NULL,
    PRIMARY KEY (mecanico_id, especialidade_id),
    FOREIGN KEY (mecanico_id) REFERENCES tbl_mecanico(idMecanico),
    FOREIGN KEY (especialidade_id) REFERENCES tbl_especialidade(idEspecialidade)
);