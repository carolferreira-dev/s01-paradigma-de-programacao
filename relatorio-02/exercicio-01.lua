-- CRIE UM PROGRAMA EM LUA QUE SOLICITE E LEIA TRES 
-- NUMEROS INTEIROS:
-- 1. M: O EXPOENTE INICIAL
-- 2. N: O EXPOENTE FINAL (ASSUMA QUE M <= N)
-- 3. BASE: A BASE DA POTENCIACAO
-- ESCREVA UMA FUNCAO CHAMADA 
-- gerarTabelaPotencias(inicio, fim, base) QUE RECEBA
-- ESSES TRES VALORES COMO PARAMETROS. A FUNCAO 
-- DEVE PERCORRER TODOS OS NUMEROS DO INTERVALO DE 
-- INICIO ATE FIM (INCLUSIVE) E EXIBIR A BASE ELEVADA A 
-- CADA UM DOS EXPOENTES NESSE INTERVALO.

-- print - na tela
print("Digite o expoente inicial (M):")
-- local variável = valor
-- tonumber - converte texto para numeros
-- io.read - leitura do que o usuario digita
local m = tonumber(io.read())

print("Digite o expoente final (N):")
local n = tonumber(io.read())

print("Digite a base:")
local base = tonumber(io.read())

-- função --
-- function nome(parametros)
function gerarTabelaPotencias(inicio, fim, base)
    -- estrutura de decisão
    -- if condicao then
    if inicio and fim and base then
        -- estrutura de repeticao
        -- for i = inicio, fim, passo do
        for i = inicio, fim do
            local resultado = base ^ i
            print(base .. "^" .. i .. "=" .. resultado)
        -- fim da for, if, função
        end
    end
end

-- chamado a função
gerarTabelaPotencias(m, n, base)