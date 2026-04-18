#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Exercicio 4
#Replicar código demonstrado no exercício

#x = t0, y = t1, i = t2, z = t5
#t3 = 1, t4 = 3
#t6 = 0, i >= 3; t6 = 1, i < 3

li $t0, 8 #x = t0
li $t1, 4 #y = t1
li $t2, 0 #i = t2
li $t3, 1 #t3 = 1
li $t4, 3 #t4 = 3

	
# COMEÇO DO LOOP 
teste_while: #Loop para calcular y
slt $t6, $t2, $t4 #t6 = 1 se t2 < t4, senão t6 = 0
beq $t6, $zero, calcular_z #Se t6 == 0 vai para calcular_z

add $t1, $t1, $t0 #Incrementa x em y
add $t2, $t2, $t3 #Incremento de 1 em i
j teste_while #retona para o loop teste_while
	
#Senão, sai pra calcular o z
calcular_z: #Calcular o valor final de Z
add $t5, $t0, $t1 #Z = t5 + t0 + t1
