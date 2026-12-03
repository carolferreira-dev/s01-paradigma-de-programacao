'FACA UM PROGRAMA QUE LEIA O PESO DE UMA PESSOA'
'(EM KG) E A QUANTIDADE DE AGUA QUE ELA INGERIU NO'
'DIA (EM ML). A META DIARIA RECOMENDADA DE AGUA E CALCULADA'
'MULTIPLICANDO O PESO DO INDIVIDUO POR 35ML.'
'- SE A QUANTIDADE INGERIDA FOR MAIOR OU IGUAL A META RECOMENDADA, EXIBA A MENSAGEM:
    ' "META ATINGIDA!" '
'- CASO CONTRARIO, EXIBA A MENSAGEM: 
    ' "META NAO ATINGIDA" '

'declaracao de variaveis'
'DIM nome AS TIPO DE VARIAVEL'
DIM peso AS DOUBLE
DIM agua AS DOUBLE
DIM meta AS DOUBLE

'entrada de dados'
'PRINT - na tela'
PRINT "Qual o seu peso?"
'INPUT - entrada de dados'
INPUT peso

PRINT "Quantidade de agua ingerida: "
INPUT agua

'desenvolvimento'
meta = peso * 35

'saida de dados'
'estrutura de decisao'
'IF (condicao) THEN'
IF agua >= meta THEN
    PRINT "Meta atingida!"
ELSE
    PRINT "Meta nao atingida"
'fim do if'
END IF

'fim do codigo'
SLEEP