# maximum.asm program
# CS 64, Z.Matni
#
# Get 3 integer inputs from the user (std.in)
# Reveal the maximum absolute value (e.g., entering -3, 2, 1 will give the answer 3)
# See assignment description for details

#Data Area (i.e. memory setup directive)
.data
	# TODO: Complete these incomplete declarations / initializations

	enter: .asciiz "Enter the next number:\n"
    newline: .asciiz "\n"
	max: .asciiz "Maximum: "

#Text Area (i.e. instructions/code directive)
.text

main:

	# TODO: Write your code here
    # You can have other labels expressed here, if you need to
	# get the number
	li $v0, 4
	la $a0, enter
	syscall
	li $v0, 5
	syscall
	move $t0, $v0 #t0 = num1

	li $v0, 4
	la $a0, enter
	syscall
	li $v0, 5
	syscall
	move $t1, $v0 #t1 = num2

	li $v0, 4
	la $a0, enter
	syscall
	li $v0, 5
	syscall
	move $t2, $v0 #t2 = num3

	# convert them to absolute value
	la $a0, max
	li $v0, 4
	syscall
abs1:
	bgt $t0, $zero, abs2
	nor $t0, $zero, $t0
	addi $t0, $t0, 1
abs2:
	bgt $t1, $zero, abs3
	nor $t1, $zero, $t1
	addi $t1, $t1, 1
abs3:
	bgt $t2, $zero, compare
	nor $t2, $zero, $t2
	addi $t2, $t2, 1
compare:
	bge $t0, $t1, t0bigger
	move $a0, $t1
	j compare2
t0bigger:
	move $a0, $t0

compare2:
	bge $t2, $a0, t2bigger
	j printa0
t2bigger:
	move $a0, $t2
printa0:
	li $v0, 1
	syscall

exit:
	# TODO: Write code to properly exit a SPIM simulation
	la $a0, newline
	li $v0, 4
	syscall
	li $v0, 10
	syscall

