.data 
  prompt:	.asciiz "Digite um numero: "
 

.text
		
li $t1, 1 #Variável de comparação

# Apresentacao da primeira mensagem (syscall codigo 4)		
addi $v0, $zero, 4  	# v0 = 4		
la $a0, prompt		# a0 recebe a mensagem
syscall      			

# Recebe input numero inteiro do usuario em v0 (syscall codigo 5)
addi $v0, $zero, 5	# v0 = 5
syscall

move $t0, $v0

jal comparar
beq $s1, $t1, menor100
j maior100

comparar:
slti $s1, $t0, 101
jr $ra

menor100:
li $t5, 100
j end

maior100:
li $t5, 999

end: