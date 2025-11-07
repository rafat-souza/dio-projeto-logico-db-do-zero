-- Query 1
-- "Quero ver a lista completa de todos os mecânicos e seus salários registrados no sistema."
SELECT nomeMecanicos, salario FROM tbl_mecanico;


-- Query 2
-- "Quais são os veículos, incluindo suas placas, que pertencem ao cliente com o CPF '11122233344' (Aline Ferreira)?"
SELECT v.placa, v.marca, v.modelo 
FROM tbl_cliente c
INNER JOIN tbl_veiculo v ON c.idCliente = v.cliente_id
WHERE c.cpf = '11122233344';


-- Query 3
-- "Qual é o valor total de peças necessárias para cada item em estoque, 
--  e qual seria o lucro bruto se vendermos todas as peças registradas com 50% de margem sobre o custo unitário?"
SELECT 
    nomePeca,
    precoUnitario AS Custo_Unitario,
    quantidadeEstoque,
    (precoUnitario * quantidadeEstoque) AS Valor_Total_Estoque,
    (precoUnitario * quantidadeEstoque * 0.50) AS Lucro_Potencial
FROM 
    tbl_peca;


-- Query 4
-- "Liste todos os serviços que foram concluídos, ordenados do mais recente para o mais antigo,
--  para facilitar a revisão dos fechamentos."
SELECT idServico, tipoServico, dataInicio, dataFim
FROM tbl_servico
WHERE dataFim IS NOT NULL 
ORDER BY dataFim DESC;


-- Query 5
-- "Quais são as especialidades de mecânicos que possuem mais de um profissional registrado, 
-- indicando áreas que podem estar sobrecarregadas ou que exigem mais atenção na equipe?"
SELECT
    E.nomeEspecialidade,
    COUNT(ME.mecanico_id) AS Total_Mecanicos_Associados
FROM
    tbl_especialidade AS E
INNER JOIN
    tbl_mecanico_especialidade AS ME ON E.idEspecialidade = ME.especialidade_id
GROUP BY
    E.nomeEspecialidade 
HAVING
    COUNT(ME.mecanico_id) > 1 
ORDER BY
    Total_Mecanicos_Associados DESC;
    

-- Query 6
-- "Qual o valor total final (Mão de Obra + Custo das Peças) de cada serviço, 
-- e qual o nome do cliente e placa do veículo associado?"
SELECT
    S.idServico,
    C.nomeCliente,
    V.placa,
    S.tipoServico,
    S.valorMaoDeObra,
    COALESCE(SUM(P.precoUnitario * SP.quantidadeUtilizada), 0) AS Custo_Total_Pecas,
    (S.valorMaoDeObra + COALESCE(SUM(P.precoUnitario * SP.quantidadeUtilizada), 0)) AS Valor_Total_Servico
FROM
    tbl_servico s
INNER JOIN 
    tbl_cliente c ON S.cliente_id = C.idCliente
INNER JOIN 
    tbl_veiculo v ON S.veiculo_id = V.idVeiculo
LEFT JOIN 
    tbl_servico_peca sp ON S.idServico = SP.servico_id
LEFT JOIN 
    tbl_peca p ON SP.peca_id = P.idPeca
GROUP BY
    S.idServico, C.nomeCliente, V.placa, S.tipoServico, S.valorMaoDeObra
ORDER BY
    Valor_Total_Servico DESC;

-- Query 7
-- "Liste o nome completo de cada mecânico e todas as suas especialidades em uma única lista separada por vírgulas."
SELECT
    M.nomeMecanicos,
    GROUP_CONCAT(E.nomeEspecialidade SEPARATOR ', ') AS Especialidades_Associadas
FROM
    tbl_mecanico m
INNER JOIN
    tbl_mecanico_especialidade me ON M.idMecanico = ME.mecanico_id
INNER JOIN
    tbl_especialidade e ON ME.especialidade_id = E.idEspecialidade
GROUP BY
    M.idMecanico, M.nomeMecanicos 
ORDER BY
    M.nomeMecanicos;

-- Query 8 
-- "Liste todos os serviços que utilizaram peças, detalhando o nome da peça,
-- a quantidade utilizada em cada serviço e o custo total da peça (preço unitário vezes a quantidade)."
SELECT
    S.idServico,
    S.tipoServico,
    S.dataInicio,
    P.nomePeca,
    SP.quantidadeUtilizada,
    P.precoUnitario AS Custo_Unitario,
    (P.precoUnitario * SP.quantidadeUtilizada) AS Custo_Total_Item
FROM
    tbl_servico S
INNER JOIN
    tbl_servico_peca SP ON S.idServico = SP.servico_id 
INNER JOIN
    tbl_peca P ON SP.peca_id = P.idPeca 
ORDER BY
    S.idServico, P.nomePeca;


