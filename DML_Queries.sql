-- DML_Queries.sql

-- Consulta 1: Histórico de Serviços de um Cliente (Uso de JOIN e WHERE)
-- Lista todas as OSs concluídas para o cliente 'Carlos Oliveira'.
SELECT
    C.Nome AS Cliente,
    V.Placa,
    OS.ID_OS,
    OS.Data_Abertura,
    OS.Valor_Total
FROM CLIENTE C
JOIN VEICULO V ON C.ID_Cliente = V.ID_Cliente
JOIN ORDEM_SERVICO OS ON V.Placa = OS.Placa_Veiculo
WHERE C.Nome = 'Carlos Oliveira' AND OS.Status_OS = 'Concluída';

-- Consulta 2: Peças com Estoque Baixo (Uso de WHERE e ORDER BY)
-- Lista as peças que estão abaixo do estoque mínimo, ordenadas pelo estoque atual.
SELECT
    Nome_Peca,
    Estoque_Atual,
    Estoque_Minimo
FROM PECA
WHERE Estoque_Atual < Estoque_Minimo
ORDER BY Estoque_Atual ASC;

-- Consulta 3: Detalhamento Completo de uma Ordem de Serviço (Uso de Múltiplos JOINs)
-- Exibe a mão de obra e as peças usadas na OS 501, incluindo o nome do mecânico.
SELECT
    OS.ID_OS,
    P.Nome_Peca,
    OSP.Quantidade_Usada,
    S.Descricao_Servico,
    M.Nome AS Mecanico_Responsavel
FROM ORDEM_SERVICO OS
LEFT JOIN OS_PECA OSP ON OS.ID_OS = OSP.ID_OS
LEFT JOIN PECA P ON OSP.ID_Peca = P.ID_Peca
LEFT JOIN OS_SERVICO OSS ON OS.ID_OS = OSS.ID_OS
LEFT JOIN SERVICO S ON OSS.ID_Servico = S.ID_Servico
LEFT JOIN MECANICO M ON OSS.ID_Mecanico = M.ID_Mecanico
WHERE OS.ID_OS = 501;

-- Consulta 4: Total Faturado por Período (Uso de SUM e GROUP BY)
-- Exibe o valor total de todas as OSs concluídas (faturadas) no mês de Novembro.
SELECT
    SUM(Valor_Total) AS Faturamento_Total_Novembro
FROM ORDEM_SERVICO
WHERE Status_OS = 'Concluída'
AND Data_Fechamento BETWEEN '2025-11-01' AND '2025-11-30';