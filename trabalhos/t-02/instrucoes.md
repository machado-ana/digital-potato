# Trabalho N2

## Proposta do Trabalho

Um certo sistema possui quatro chaves de entrada (D, C, B e A) e três saídas (X, Y e Z). As chaves devem ser identificadas pelos códigos:

| Chaves de Entrada | Codificador de Prioridade<br>X Y Z |
| :---: | :---: |
| Chave sw3 - D | 0 0 1 |
| Chave sw2 - C | 1 1 0 |
| Chave sw1 - B | 0 1 1 |
| Chave sw0 - A | 1 0 1 |

Utilizando mapa de karnaugh, projete o circuito que apresente qual chave foi acionada (indicação do código da chave em um display de 7 segmentos, por exemplo chave 3 deve aparecer 3 no display). O circuito  deve  considerar  prioridade  no  caso  de  mais  de  uma  chave  ser  acionada.

A  prioridade  deve seguir  a  ordem  D,  C,  B  e  A.  Por  exemplo,  quando  a  chave  D  for  pressionada,  independente  do
acionamento de outras chaves (supor chaves 3 e 2 acionadas em conjunto, ou mesmo as 4 chaves), o circuito deverá apresentar em sua saída o código 001, ou apresentar no display o número 3. No caso de nenhuma chave ser pressionada o display de 7 segmentos deve ser mantido apagado.

Observar  que  o  decodificador  do  exercício  deve  ser  projetado  para  atender  os  requisitos  discutidos. Esse decodificador é diferente do decodificador BCD ou Hexadecimal para 7 segmentos.

## Atribuição de nota

- O  exercício  deve  ser  apresentado  de  forma  individual  ao  professor  em  horário  a  ser combinado até o dia 7 de dezembro.
- O trabalho envolve desenvolvimento teórico da soluções de circuito, desenvolvimento de códigos Verilog necessários para implementação e teste dos circuitos e comprovação de  operação  por  simulação  de  todos  os  blocos  e  do  circuito  final.  Ao  apresentar  o
professor  poderá  avaliar  com  o  aluno  qualquer  circuito  e/ou  simulação.  A  operação também deverá ser comprovada na placa DE10-Lite e demonstrada para  o  professor.
- Será avaliado a operação correta na placa e/ou o procedimento de gravação.
- A partir do dia 16 de novembro o professor estará no horário de aula de cada turma no laboratório  LSE  para  permitir  acesso  ao  ambiente  de  desenvolvimento  e  para disponibilização da Placa DE10-Lite.
