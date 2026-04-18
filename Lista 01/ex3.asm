#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Exercício 3
#Dado x e y, alocar 6 em t5 caso sejam iguais, caso contrário alocar 5

li $t0, 1 #x
li $t1, 10 #y
#Se x!= y, z = 5; se x == y, z = 6

bne $t0, $t1, diferentes # x != y -> vai pro diferentes
#Se x == y
li $t5, 6 #Aloca 6 em t5
j fim #Vai para fim

diferentes: #Caso x e y sejam diferentes
li $t5, 5 #Aloca 5 em t5

fim:#Fim do código
