#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Lista 03 - Exercício 03

.data
	prompt1: .asciiz "Digite um número: "
	prompt2: .asciiz "Digite outro número: "
.text

li $t3, 2 # variável para dividir o número
li $t5, 1

addi $v0, $zero, 4  	# v0 = 4		
la $a0, prompt1		# a0 recebe a mensagem
syscall   

# Recebe input numero inteiro do usuario em v0 (syscall codigo 5)
addi $v0, $zero, 5	# v0 = 5
syscall

move $t1, $v0 # guarda o valor de input em t1

addi $v0, $zero, 4  	# v0 = 4		
la $a0, prompt2		# a0 recebe a mensagem
syscall   

# Recebe input numero inteiro do usuario em v0 (syscall codigo 5)
addi $v0, $zero, 5	# v0 = 5
syscall

move $t2, $v0 # guarda o segundo valor de input em t1

slt $s1, $t2, $t1 #se t1 > t2 -> s1 = 1
beq $s1, $zero, loop #Se nao vai direto para o loop

# Coloca o maior valor em t2 e o menor em t1
move $t4, $t1
move $t1, $t2
move $t2, $t4

# Algoritmo de euclides para calcular o mdc
loop:
rem $t3, $t2, $t1 #calcula o resto da divisão entre t2 e t1
beq $t3, $zero, fim #se o resto for zero vai para o fim
move $t2, $t1
move $t1, $t3
j loop

# Aloca o último resto diferente de 0 como MDC(t5)
fim:
move $t5, $t1




