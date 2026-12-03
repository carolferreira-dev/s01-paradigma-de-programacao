'FACA UM PROGRAMA QUE DEFINA UM PIN NUMERICO FIXO NO CODIGO (EX: 4321).
'PECA PARA O USUARIO DIGITAR O PIN DE ACESSO.
'- ENQUANTO O PIN DIGITADO FOR INCORRETO, EXIBA "PIN INVALIDO. TENTE NOVAMENTE."
'  E PECA O PIN NOVAMENTE.
'- QUANDO O PIN FOR CORRETO, EXIBA "TRANSACAO AUTORIZADA!"

'declaracao de variaveis'
'DIM nome TIPO DA VARIAVEL'
DIM pin_fixo AS INTEGER = 4321 ' = VALOR'
DIM pin_informado AS INTEGER

'entrada de dados'
'PRINT - na tela'
PRINT "Informe o PIN de acesso: "
'INPUT - entrada de dados'
INPUT pin_informado

'desenvolvimento'
'repete enquanto o PIN digitado for diferente (<>) do PIN fixo'
'WHILE nome da variável diferente nome da outra variável'
WHILE pin_informado <> pin_fixo
    PRINT "PIN invalido. Tente novamente."
    PRINT "Informe o PIN de acesso: "
    INPUT pin_informado
WEND 'WEND - fim do loop'

'saida de dados'
'PRINT - na tela'
PRINT "Transacao autorizada!"

'fim do codigo'
SLEEP