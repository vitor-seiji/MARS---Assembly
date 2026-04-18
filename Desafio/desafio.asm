.data
menu: .asciiz "Menu\n"
op1: .asciiz "1 - Imprimir todos os números do vetor\n"
op2: .asciiz "2 - Insira um novo numero no vetor\n"
op3: .asciiz "3 - Encontrar e imprimir o maior número do vetor\n"
op4: .asciiz "4 - Ordenar os números do vetor utilizando BubbleSort\n"
op5: .asciiz "5 - Sair do menu\n"
opcao: .asciiz "Digite sua opção: "
input: .asciiz "Insira um número: "
posicao: .asciiz "Posicao a ser modificada(0-4): "
maior: .asciiz "Maior numero: "
default: .asciiz "Opção Invalida"
espaco: .asciiz " "
pulaLinha: .asciiz "\n"
.text

li $t1, 268500992
li $t0, 1
sw $t0, ($t1) 
li $t0, 2
sw $t0, 4($t1)
li $t0, 3
sw $t0, 8($t1)
li $t0, 4
sw $t0, 12($t1)
li $t0, 5
sw $t0, 16($t1)

loop:

li $v0, 4
la $a0, pulaLinha
syscall

li $v0, 4
la $a0, menu
syscall

li $v0, 4
la $a0, op1
syscall

li $v0, 4
la $a0, op2
syscall

li $v0, 4
la $a0, op3
syscall

li $v0, 4
la $a0, op4
syscall

li $v0, 4
la $a0, op5
syscall

li $v0, 4
la $a0, opcao
syscall

addi $v0, $zero, 5	# v0 = 5
syscall
# v0 vai receber numero do usuario


beq $v0, 1, opcao1
beq $v0, 2, opcao2
beq $v0, 3, opcao3
beq $v0, 4, opcao4
beq $v0, 5, end

li $v0, 4
la $a0, default
syscall

j loop

opcao1:	
li $t1, 268500992
lw $t0, ($t1)
li $v0, 1       # Código 1 é print_int
move $a0, $t0   # Move o valor do contador ($t0) para $a0
syscall       # Chama o sistema para imprimir o inteiro
li $v0, 4
la $a0, espaco
syscall
lw $t0, 4($t1)
li $v0, 1       
move $a0, $t0   
syscall 
li $v0, 4
la $a0, espaco
syscall
lw $t0, 8($t1)
li $v0, 1      
move $a0, $t0   
syscall 
li $v0, 4
la $a0, espaco
syscall
lw $t0, 12($t1)
li $v0, 1       
move $a0, $t0   
syscall 
li $v0, 4
la $a0, espaco
syscall
lw $t0, 16($t1)
li $v0, 1       
move $a0, $t0   
syscall 

li $v0, 4
la $a0, pulaLinha
syscall

j loop

opcao2:	
li $t2, 268500992
#Posição do vetor a ser alterada
li $v0, 4
la $a0, posicao
syscall

addi $v0, $zero, 5	# v0 = 5
syscall
move $t0, $v0 #Guarda o pasição em t0

#Número a ser colocado na posição
li $v0, 4
la $a0, input
syscall
addi $v0, $zero, 5	# v0 = 5
syscall
move $t1, $v0 #Guarda o número em t1

beq $t0, 0, pos0
beq $t0, 1, pos1
beq $t0, 2, pos2
beq $t0, 3, pos3
beq $t0, 4, pos4

pos0:
sw $t1, ($t2)
j loop
pos1:
sw $t1, 4($t2)
j loop
pos2:
sw $t1, 8($t2)
j loop
pos3:
sw $t1, 12($t2)
j loop
pos4:
sw $t1, 16($t2)
j loop

opcao3:	
    li $t0, 268500992  # Endereço base
    lw $t3, 0($t0)     # $t3 inicia com o primeiro elemento (o "maior" atual)
    li $t1, 4          # Precisamos comparar com os outros 4 elementos

loopOp3:
    beq $t1, $zero, print # Se testou os 4 restantes, vai para o print
    addi $t0, $t0, 4      # Move para o próximo endereço
    lw $t2, 0($t0)        # Carrega o próximo número
    
    addi $t1, $t1, -1     # Decrementa o contador
    
    ble $t2, $t3, loopOp3 # Se o novo ($t2) <= maior ($t3), ignora
    move $t3, $t2         # Se for maior, atualiza $t3
    j loopOp3

print:
    li $v0, 4
    la $a0, maior
    syscall

    li $v0, 1
    move $a0, $t3         # Imprime o maior valor encontrado
    syscall
    
    j loop  

opcao4:	
    li $t0, 268500992
    lw $t1, ($t0)
    lw $t2, 4($t0)
    lw $t3, 8($t0)
    lw $t4, 12($t0)
    lw $t5, 16($t0)
    
    ble $t1, $t2, p1_2
    move $t7, $t1
    move $t1, $t2
    move $t2, $t7
   
p1_2:
  
    ble $t2, $t3, p1_3
    move $t7, $t2
    move $t2, $t3
    move $t3, $t7
   
p1_3:
    # if t2 > t3 troca
    ble $t3, $t4, p1_4
    move $t7, $t3
    move $t3, $t4
    move $t4, $t7

p1_4:

    ble $t4, $t5, passo2
    move $t7, $t4
    move $t4, $t5
    move $t5, $t7

passo2:
    # if t0 > t1 troca
    ble $t1, $t2, p2_2
    move $t7, $t1
    move $t1, $t2
    move $t2, $t7
 
p2_2:
    # if t1 > t2 troca
    ble $t2, $t3, p2_3
    move $t7, $t2
    move $t2, $t3
    move $t3, $t7

p2_3:

    ble $t3, $t4, passo3
    move $t7, $t3
    move $t3, $t4
    move $t4, $t7

passo3:
    # if t0 > t1 troca
    ble $t1, $t2, p3_2
    move $t7, $t1
    move $t1, $t2
    move $t2, $t7

p3_2:
    ble $t2, $t3, passo4
    move $t7, $t2
    move $t2, $t3
    move $t3, $t7

passo4:
    ble $t1, $t2, ordenado
    move $t7, $t1
    move $t1, $t2
    move $t2, $t7

ordenado:
    sw $t1, ($t0)
    sw $t2, 4($t0)
    sw $t3, 8($t0)
    sw $t4, 12($t0)
    sw $t5, 16($t0)

j loop
    
end:	
