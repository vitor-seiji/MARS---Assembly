#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519


#Lista 02 - Exercício 01

#Atribuição com o primeiro endereço de memória
li $v0, 268500992

#Atribuição dos valores do RA
li $t0, 1 
li $t1, 9

#Soma dos valores do RA(1 + 9 = 10)
add $t0, $t0, $t1

#Atribuição da soma no offset
sw $t0, 8($v0)#8 valor mais próximo de 10





