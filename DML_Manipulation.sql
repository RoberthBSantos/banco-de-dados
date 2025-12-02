-- DML_Manipulation.sql

-- 1. Comando UPDATE
-- A OS 502 (Troca de Óleo) é finalizada. Atualiza o status, a data de fechamento e calcula o Valor_Total.
UPDATE ORDEM_SERVICO
SET Status_OS = 'Concluída', Data_Fechamento = '2025-12-01', Valor_Total = 220.00 -- 4 * 35.00 (peça) + 80.00 (serviço)
WHERE ID_OS = 502;

-- 2. Comando UPDATE
-- Ajustar o preço de custo unitário de uma peça (Pastilha de Freio) devido a reajuste do fornecedor.
UPDATE PECA
SET Preco_Unitario = 90.00
WHERE ID_Peca = 301;

-- 3. Comando UPDATE
-- Atualizar o KM de um veículo após a manutenção (USANDO A PLACA COMO CONDIÇÃO)
UPDATE VEICULO
SET KM_Atual = 75500
WHERE Placa = 'ABC1234';

-- 1. Comando DELETE
-- Excluir uma Ordem de Serviço recém-aberta que foi cancelada pelo cliente antes da execução.
-- ATENÇÃO: É necessário excluir os itens associados (OS_PECA, OS_SERVICO) antes de excluir a OS principal devido às chaves estrangeiras.
DELETE FROM OS_PECA WHERE ID_OS = 503;
DELETE FROM OS_SERVICO WHERE ID_OS = 503;
DELETE FROM ORDEM_SERVICO WHERE ID_OS = 503;

-- 2. Comando DELETE
-- Excluir um registro de serviço (mão de obra) que não será mais oferecido (Exemplo: Alinhamento e Balanceamento, ID 403).
DELETE FROM SERVICO
WHERE ID_Servico = 403;

-- 3. Comando DELETE
-- Excluir um Fornecedor que faliu (Assumindo que todas as peças dele foram retiradas do estoque ou re-associadas).
DELETE FROM FORNECEDOR
WHERE ID_Fornecedor = 3;