-- CRIE UM PROGRAMA EM LUA QUE CONTENHA 
-- OBRIGATORIAMENTE SUBFUNCOES DEDICADAS PARA CADA 
-- UMA DAS SEGUINTES OPERACOES SOBRE DOIS NUMEROS:
-- 1. calcularMedia(a, b): RETORNA A MEDIA ARITMETICA ENTRE OS DOIS VALORES.
-- 2. encontrarMaior(a, b): RETORNA O MAIOR VALOR ENTRE OS DOIS NUMEROS.
-- 3. calcularDiferencaAbsoluta(a, b): RETORNA A DIFERENCA POSITIVA ENTRE OS
--    NUMEROS (OU SEJA, |a - b|).
-- CRIE UMA FUNCAO PRINCIPAL CHAMADA 
-- analisarNumeros(n1, n2, operacao) QUE RECEBA DOIS 
-- NUMEROS E UM TEXTO INDICANDO A OPERACAO DESEJADA ("media", "maior" OU "diferenca").
-- A FUNCAO PRINCIPAL DEVE CHAMAR A SUBFUNCAO CORRESPONDENTE E RETORNAR O
-- RESULTADO CALCULADO.
-- CASO A OPERACAO INFORMADA SEJA INVALIDA, RETORNE A 
-- MENSAGEM DE ERRO: "Operacao invalida!".

-- subfuncoes
function calcularMedia(a, b)
    return (a + b) / 2
end

function encontrarMaior(a, b)
    if a > b then
        return a
    else
        return b
    end
end

function calcularDiferencaAbsoluta(a, b)
    if a > b then
        return a - b
    else
        return b - a
    end
end

-- função principal
function analisarNumeros(n1, n2, operacao)
    -- if condicao == valor then
    if operacao == "media" then
        -- return subfuncoes
        return calcularMedia(n1, n2)
    -- elseif condicao then
    elseif operacao == "maior" then
        return encontrarMaior(n1, n2)
    elseif operacao == "diferenca" then
        return calcularDiferencaAbsoluta(n1, n2)
        --else
    else
        return "Operacao invalida!"
        --fim do if e da função
    end
end

-- print - na tela
print("Digite o primeiro numero:")
-- local nome = valor
-- tonumber - converte texto para numero
-- io.read() - ler o que usuario digita
local num1 = tonumber(io.read())

print("Digite o segundo numero:")
local num2 = tonumber(io.read())

print("Digite a operacao (\"media\", \"maior\" ou \"diferenca\"):")
local op = io.read()

if num1 and num2 and op then
    local resultado_final = analisarNumeros(num1, num2, op)
    print("Resultado: " .. resultado_final)
end