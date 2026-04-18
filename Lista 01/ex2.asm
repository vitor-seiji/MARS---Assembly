#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Exercício 2
#Dado dois números diferentes guarde o maior em t5 e o menor em t6

li $t0, 22 #t0 = 22
li $t1, 10 #t1 = 33

slt $t2, $t0, $t1 #t2 = 1 se t0 < t1; t2 = 0 se t0 > t1
 
bne $t2, $zero, t1_maior # se t2 == 0 vai para tl_maior

#Caso t0 seja maior que t1
#t0 > t1
move $t6, $t0 #Aloca t0 em t6
move $t5, $t1 #Aloca t1 em t5
j fim #Vai para fim

t1_maior:#Caso em que t1 é maior
	#t1 > t5
	move $t6, $t1 #Aloca t1 em t6
	move $t5, $t0 #Aloca t0 em t5
	
fim:#Fim do código
