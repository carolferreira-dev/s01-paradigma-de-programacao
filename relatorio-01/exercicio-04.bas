'FACA UM PROGRAMA QUE PECA E LEIA:
'- A DISTANCIA PERCORRIDA EM UM TREINO DE CORRIDA (EM QUILOMETROS)
'- O TEMPO TOTAL GASTO PARA COMPLETAR A CORRIDA (EM MINUTOS)
'CALCULE O PACE MEDIO DO CORREDOR (TEMPO GASTO POR QUILOMETRO):
'PACE = TEMPO / DISTANCIA
'AO FINAL, EXIBA O VALOR DO PACE MEDIO CALCULADO (EM MIN/KM)

'declaracao de variaveis'
'DIM nome TIPO DA VARIÁVEL'
DIM distancia AS DOUBLE
DIM tempo AS DOUBLE
DIM pace_medio AS DOUBLE

'entrada de dados'
'PRINT - na tela'
PRINT "Distancia (km): "
'INPUT - entrada de dados'
INPUT distancia

PRINT "Tempo (minutos): "
INPUT tempo

'desenvolvimento'
'IF nome da variável simbolo outra variável THEN - estrutura de decisão'
IF distancia > 0 THEN 'evita divisao por zero'
    pace_medio = tempo / distancia

    'PRINT saida de dados'
    PRINT "O pace medio: "; pace_medio; " min/km"
ELSE
    PRINT "Distancia invalida. Digite um valor maior que zero."
END IF 'END IF - fim da estrutura de decisão'

'fim do codigo'
SLEEP