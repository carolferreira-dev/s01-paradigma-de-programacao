-- CRIE UM PROGRAMA EM LUA QUE SOLICITE AO USUARIO 
-- A QUANTIDADE N DE ELEMENTOS DE UMA TABELA E, 
-- EM SEGUIDA, LEIA ESSES N NUMEROS INTEIROS PARA PREENCHE-LA.
-- DEPOIS DE PREENCHER A TABELA, PECA AO USUARIO 
-- PARA DIGITAR UM NUMERO INTEIRO QUE SERVIRA COMO LIMITE (K).
-- ESCREVA UMA FUNCAO CHAMADA filtrarMaiores(tabela, limite) QUE RECEBA A TABELA
-- ORIGINAL E O LIMITE K COMO PARAMETROS. A FUNCAO DEVE PERCORRER A TABELA E
-- RETORNAR UMA NOVA TABELA CONTENDO APENAS OS NUMEROS QUE FOREM
-- ESTRITAMENTE MAIORES QUE K.
-- AO FINAL, IMPRIMA OS ELEMENTOS DESSA NOVA TABELA NO PROGRAMA PRINCIPAL.

-- print - na tela
print("Digite a quantidade de elementos (N):")
-- local nome = valor
-- tonumber - converte o texto para numero
-- io.read() - lê o que o usuario digita
local n_elem = tonumber(io.read())
-- tabela vazia, depois são preenchedo com table.insert
local tabela_original = {}

-- estrutura de decisao
-- if condicao then
if n_elem then
    -- estrutura de repeticao
    -- for i = valor, variável do
    for i = 1, n_elem do
        print("Digite o elemento " .. i .. ":")
        local elemento = tonumber(io.read())
        -- table.insert - inserir na tabela 
        table.insert(tabela_original, elemento)
        -- fim for e if
    end
end

print("Digite o valor limite (K):")
local limite_k = tonumber(io.read())

-- funcao
-- functions nome(parametros)
function filtrarMaiores(tabela, limite)
    local nova_tabela = {}
    -- percorrer uma tabela de 1 ate o tamanho
    for i = 1, #tabela do
        if tabela[i] > limite then
            table.insert(nova_tabela, tabela[i])
        end
    end
    -- return - retorna o valor da tabela
    return nova_tabela
end

if limite_k then
    local maiores = filtrarMaiores(tabela_original, limite_k)
    print("Elementos maiores que " .. limite_k .. " ---")
    for i = 1, #maiores do
        print(maiores[i])
    end
end