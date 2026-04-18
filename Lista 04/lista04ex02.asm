.data
msg: .asciiz "Vetor ja ordenado"

.text


main:
    # Valores a sem ordenados
    li $t0, 6
    li $t1, 2
    li $t2, 8
    li $t3, 1

    li $s0, 0          # variável de troca (0 = nenhuma troca)

    
    # if t0 > t1 troca
    ble $t0, $t1, p1_2
    move $t4, $t0
    move $t0, $t1
    move $t1, $t4
    li $s0, 1
p1_2:
    # if t1 > t2 troca
    ble $t1, $t2, p1_3
    move $t4, $t1
    move $t1, $t2
    move $t2, $t4
    li $s0, 1
p1_3:
    # if t2 > t3 troca
    ble $t2, $t3, passo2
    move $t4, $t2
    move $t2, $t3
    move $t3, $t4
    li $s0, 1

   
passo2:
    # if t0 > t1 troca
    ble $t0, $t1, p2_2
    move $t4, $t0
    move $t0, $t1
    move $t1, $t4
    li $s0, 1
p2_2:
    # if t1 > t2 troca
    ble $t1, $t2, passo3
    move $t4, $t1
    move $t1, $t2
    move $t2, $t4
    li $s0, 1

   
passo3:
    # if t0 > t1 troca
    ble $t0, $t1, fim
    move $t4, $t0
    move $t0, $t1
    move $t1, $t4
    li $s0, 1

   
fim:
    # se nenhuma troca ocorreu
    bne $s0, $zero, exit

    li $v0, 4
    la $a0, msg
    syscall

exit:
    li $v0, 10
    syscall
