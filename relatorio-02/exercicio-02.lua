-- CRIE UM PROGRAMA EM LUA QUE PECA AO USUARIO A 
-- QUANTIDADE N DE ELEMENTOS DE UMA TABELA E, EM 
-- SEGUIDA, LEIA ESSES N NUMEROS INTEIROS PARA PREENCHE-LA.
-- DEPOIS DE PREENCHER A TABELA, SOLICITE AO USUARIO UM 
-- NUMERO INTEIRO ADICIONAL X (O NUMERO A SER BUSCADO).
-- ESCREVA UMA FUNCAO CHAMADA 
-- contarOcorrencias(tabela, alvo) QUE RECEBA A TABELA E 
-- O VALOR X COMO PARAMETROS. A FUNCAO DEVE PERCORRER TODOS OS
-- ELEMENTOS DA TABELA E RETORNAR APENAS A 
-- QUANTIDADE DE VEZES QUE O NUMERO X APARECE NELA.

-- print - na tela
print("Digite a quantidade de elementos (N):")
-- local variavel = valor
-- tonumber - converter texto para número
-- io.read() - leitura do que o usuario digita
local n_elementos = tonumber(io.read())
local minha_tabela = {}

-- estrutura de decisão
-- if condicao then
if n_elementos then
    -- estrutura de repeticao
    -- for i = valor, variavel do
    for i = 1, n_elementos do
        print("Digite o elemento " .. i .. ":")
        local elemento = tonumber(io.read())
        -- table.insert - inserir na tabela
        table.insert(minha_tabela, elemento)
    end
end

print("Digite o numero X a ser buscado:")
local x = tonumber(io.read())

-- funcao
-- functions nome(parametros)
function contarOcorrencias(tabela, alvo)
    local contador = 0
    -- percorrer tabela de 1 ate o tamanho dela
    for i = 1, #tabela do
        if tabela[i] == alvo then
            contador = contador + 1
            -- fim do if e for
        end
    end
    -- return - valor que a funcao vai devolver
    return contador
end

if x then
    -- chamar a funcao
    local vezes = contarOcorrencias(minha_tabela, x)
    print("O numero " .. x .. " aparece " .. vezes .. " vez(es) na tabela.")
end