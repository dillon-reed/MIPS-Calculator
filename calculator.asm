.data
ops: .asciiz "\n===== MIPS CALCULATOR =====\n\n1. Addition\n2. Subtraction\n3. Multiplication\n4. Division\n5. Exit\n\nEnter your choice: "
first: .asciiz "Enter first integer: "
second: .asciiz "Enter second integer: "
result: .asciiz "Result: "
remmsg: .asciiz " Remainder: "
invalid: .asciiz "Invalid selection.\n"
zero: .asciiz "Cannot divide by zero.\n"
overflow: .asciiz "Result exceeds signed 32-bit range.\n"
nl: .asciiz "\n"
bye: .asciiz "Goodbye!\n"
.text
.globl main
main:
calculator:
    li $v0, 4
    la $a0, ops
    syscall
    li $v0, 5
    syscall
    move $s0, $v0
    beq $s0, 5, exit
    blt $s0, 1, bad_op
    bgt $s0, 4, bad_op
    li $v0, 4
    la $a0, first
    syscall
    li $v0, 5
    syscall
    move $s1, $v0
    li $v0, 4
    la $a0, second
    syscall
    li $v0, 5
    syscall
    move $s2, $v0
    beq $s0, 1, add_op
    beq $s0, 2, sub_op
    beq $s0, 3, mul_op
    beqz $s2, divide_zero
    li $t0, 0x80000000
    bne $s1, $t0, divide_op
    beq $s2, -1, bad_range
divide_op:
    div $s1, $s2
    mflo $s3
    mfhi $s4
    j print_result
add_op:
    addu $s3, $s1, $s2
    xor $t0, $s1, $s2
    bltz $t0, print_result
    xor $t0, $s1, $s3
    bltz $t0, bad_range
    j print_result
sub_op:
    subu $s3, $s1, $s2
    xor $t0, $s1, $s2
    bgez $t0, print_result
    xor $t0, $s1, $s3
    bltz $t0, bad_range
    j print_result
mul_op:
    mult $s1, $s2
    mflo $s3
    mfhi $t0
    sra $t1, $s3, 31
    bne $t0, $t1, bad_range
print_result:
    li $v0, 4
    la $a0, result
    syscall
    li $v0, 1
    move $a0, $s3
    syscall
    bne $s0, 4, result_end
    li $v0, 4
    la $a0, remmsg
    syscall
    li $v0, 1
    move $a0, $s4
    syscall
result_end:
    jal newline
    j calculator
bad_op:
    la $a0, invalid
    j calc_error
divide_zero:
    la $a0, zero
    j calc_error
bad_range:
    la $a0, overflow
calc_error:
    li $v0, 4
    syscall
    j calculator
newline:
    li $v0, 4
    la $a0, nl
    syscall
    jr $ra
exit:
    li $v0, 4
    la $a0, bye
    syscall
    li $v0, 10
    syscall
