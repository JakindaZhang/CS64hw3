# arithmetic.asm program
# CS 64, Z.Matni
#
# 1. Prompt the user for 3 inputs: a, b, c
# 2. Calculate 32*(8*b – 2*a) + 5*c using only one mult instruction
# 3. Print out the result

.text
main:
	# TODO: Write your code here!
	#a = t0, b = t1, c = t2
	li $v0, 5
	syscall
	move $t0, $v0
	li $v0, 5
	syscall
	move $t1, $v0
	li $v0, 5
	syscall
	move $t2, $v0
	sll $t1, $t1, 3
	sll $t0, $t0, 1
	li $t3, 5
	mult $t2, $t3
	mflo $t2
	sub $a0, $t1, $t0
	sll $a0, $a0, 5
	add $a0, $a0, $t2

	li $v0, 1
	syscall

exit:
	# Exit SPIM: Write your code here!
	li $v0, 10
	syscall
