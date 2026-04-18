#Ana Paula Barros dee Jesus - RA00359004
#Pedro Cione Barbosa - Ra00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Lista 02 - Exercício 02

#Atribuição da primeira posição da memória
li $v0, 268500992

#Atribuição das notas
li $s0, 6
li $s1, 2
li $s2, 8
li $s3, 4
li $s4, 9
li $s5, 1
li $s6, 7
li $s7, 10
li $t8, 2
li $t9, 5

#Atribuição das notas na memória
sw $s0, ($v0)
sw $s1, 4($v0)
sw $s2, 8($v0)
sw $s3, 12($v0)
sw $s4, 16($v0)
sw $s5, 20($v0)
sw $s6, 24($v0)
sw $s7, 28($v0)
sw $t8, 32($v0)
sw $t9, 36($v0)

#Variável para armazenar a maior nota
lw $t5, 0($v0)

#Variável para armazenar a menor nota
lw $t6, 0($v0)

#Variável para armzenar as notas menores que 5
li $t7, 0

#Controle para o loop rodar 10 vezes
li $t1, 10

loop:
	beqz $t1, fim #Verifica se t1 == 0
	lw $t2, 0($v0) #Atribui em t2(nota atual) o valor apontado por v0
	ble $t2, $t5, nao_maior #Se t2 <= t5(maior nota)
	move $t5, $t2 #Se for maior atualiza em t5

nao_maior:
	bge $t2, $t6, nao_menor #verifica se t2 >= t6(menor nota)
	move $t6, $t2 #Se for menor atualiza em t6

nao_menor:
	bge $t2, 5, nao_conta #Se nota >= 5 nao conta
	add $t7, $t7, 1 #Incrementa 1 no contador t7(notas < 5)
	
nao_conta:
	addi $v0, $v0, 4 #Proguide com a memória 
	addi $t1, $t1, -1 #Reduz 1 do contador t1
	j loop #Volta para o loop

fim: #Fim do programa

	
	
	 
	











