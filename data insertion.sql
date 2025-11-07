USE db_oficina; 

INSERT INTO tbl_cliente (nomeCliente, telefone, endereco, cpf, cnpj) VALUES
('Aline Ferreira', '21988887777', 'Rua das Flores, 10, Rio de Janeiro', '11122233344', NULL),
('Roberto Carlos', '11966665555', 'Av. Paulista, 500, São Paulo', '55566677788', NULL),
('Transportes Rápidos S.A.', '41300090000', 'Rua Industrial, 1200, Curitiba', NULL, '99888777000100');
select * from tbl_cliente;

INSERT INTO tbl_veiculo (placa, marca, modelo, ano, cliente_id) VALUES
('DEF1234', 'Volkswagen', 'Gol', 2015, 1),
('GHI5678', 'Hyundai', 'HB20', 2020, 2),
('MNO9012', 'Mercedes-Benz', 'Sprinter', 2018, 3);
select * from tbl_veiculo;

INSERT INTO tbl_mecanico (nomeMecanicos, salario) VALUES
('Carlos Eduardo', 3500.00),
('Patrícia Gomes', 4200.00),
('Marcos Silva', 3800.00),
('Felipe Mendes', 3500.00),
('Julia Almeida', 4200.00);
INSERT INTO tbl_mecanico (nomeMecanicos, salario) VALUES
('João Silva', 3000.00);
select * from tbl_mecanico;

INSERT INTO tbl_peca (nomePeca, descricao, precoUnitario, quantidadeEstoque) VALUES
('Filtro de Ar', 'Filtro de ar do motor', 35.00, 150),
('Lâmpada LED', 'Lâmpada de farol H7', 45.00, 80),
('Amortecedor Dianteiro', 'Par de amortecedores', 180.00, 40),
('Pneu Aro 15', 'Pneu 185/65 R15', 320.00, 100);
select * from tbl_peca;

INSERT INTO tbl_servico (tipoServico, valorMaoDeObra, dataInicio, dataFim, veiculo_id, cliente_id) VALUES
( 'Troca de Óleo e Filtros', 90.00, '2025-10-25', '2025-10-25', 1, 1),
( 'Serviços Elétricos', 120.00, '2025-10-26', '2025-10-26', 2, 2),
( 'Manutenção de Suspensão', 450.00, '2025-10-27', NULL, 3, 3),
( 'Alinhamento e Balanceamento', 100.00, '2025-11-01', '2025-11-01', 1, 1);
select * from tbl_servico;

INSERT INTO tbl_servico_mecanico (servico_id, mecanico_id) VALUES
(1, 1),
(2, 2),
(3, 1),
(3, 3),
(4, 4);

INSERT INTO tbl_servico_peca (servico_id, peca_id, quantidadeUtilizada) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 2),
(3, 4, 4);
select * from tbl_servico_peca;

INSERT INTO tbl_especialidade (nomeEspecialidade) VALUES
('Geral'),                   
('Suspensão'),                 
('Eletrônica/Injeção'),       
('Pneus e Alinhamento'),       
('Motor'),                    
('Freios'),                   
('Transmissão e Câmbio'),      
('Funilaria e Pintura');       
select * from tbl_especialidade;

INSERT INTO tbl_mecanico_especialidade (mecanico_id, especialidade_id) VALUES
(1, 5),
(3, 5),
(4, 5),
(2, 6),
(5, 6),
(1, 1),
(2, 3),
(3, 4),
(4, 2),
(5, 7);
INSERT INTO tbl_mecanico_especialidade (mecanico_id, especialidade_id) VALUES
(6, 2);
select * from tbl_mecanico_especialidade;