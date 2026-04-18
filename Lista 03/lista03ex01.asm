#Ana Paula Barros de Jesus - RA00359004
#Pedro Cione Barbosa - RA00360136
#Vitor Seiji Colombo Nishida - RA00358519

#Lista 03 - Exercício 01

.data
	prompt: .asciiz "Digite um número: "
.text

li $t7, 1 # variavel de comparação

addi $v0, $zero, 4  	# v0 = 4		
la $a0, prompt		# a0 recebe a mensagem
syscall   

# Recebe input numero inteiro do usuario em v0 (syscall codigo 5)
addi $v0, $zero, 5	# v0 = 5
syscall

move $t1, $v0 # guarda o valor de input em t1

slti $s1, $t1, 80 #verifica se o valor é menor que 80
beq $s1, $t7, menor80# se for vai para o próximo caso
li $t5, 3 #Se não for aloca 3 em t5 e vai para o fim
j end

menor80:
slti $s1, $t1, 31 #verifica se o valor é menor que 30
beq $s1, $t7, menor31# se for vai para o próximo caso
li $t5, 2#Se não for aloca 2 em t5 e vai para o fim
j end

menor31:
li $t5, 1#Se não for aloca 1 em t5 e vai para o fim

end: # Fim do código



