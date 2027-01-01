	.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

########## YOUR CODE STARTS HERE ##########
reverse:
#  void reverse(ElemReverse* elemReverse) {
#    short index = (short)(*((signed char*)&elemReverse->index));
#    elemReverse->index = index + 1;
#    bool res = elemReverse->rfn(elemReverse);
#    if (!res) {
#        return;
#    }
#    reverse(elemReverse);
#  }
########## implement reverse here ##########
    # write your solution here

########## YOUR CODE ENDS   HERE ##########


charReverse:
  lw a0, 4(sp)
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	a0,12(sp)
	lw	a5,12(sp)
	sw	a5,28(sp)
	lw	a5,28(sp)
	lbu	a4,0(a5)
	lbu	a3,1(a5)
	slli	a3,a3,8
	or	a4,a3,a4
	lbu	a3,2(a5)
	slli	a3,a3,16
	or	a4,a3,a4
	lbu	a5,3(a5)
	slli	a5,a5,24
	or	a5,a5,a4
	sw	a5,24(sp)
	lw	a0,24(sp)
	call	strlen
	mv	a5,a0
	sw	a5,20(sp)
	lw	a5,28(sp)
	lbu	a4,8(a5)
	lbu	a5,9(a5)
	slli	a5,a5,8
	or	a5,a5,a4
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,18(sp)
	lh	a4,18(sp)
	lw	a5,20(sp)
	srli	a3,a5,31
	add	a5,a3,a5
	srai	a5,a5,1
	blt	a4,a5,.L6
	li	a5,0
	j	.L7
.L6:
	lh	a5,18(sp)
	lw	a4,24(sp)
	add	a5,a4,a5
	lbu	a5,0(a5)
	sb	a5,17(sp)
	lh	a5,18(sp)
	lw	a4,20(sp)
	sub	a5,a4,a5
	addi	a5,a5,-1
	lw	a4,24(sp)
	add	a4,a4,a5
	lh	a5,18(sp)
	lw	a3,24(sp)
	add	a5,a3,a5
	lbu	a4,0(a4)
	sb	a4,0(a5)
	lh	a5,18(sp)
	lw	a4,20(sp)
	sub	a5,a4,a5
	addi	a5,a5,-1
	lw	a4,24(sp)
	add	a5,a4,a5
	lbu	a4,17(sp)
	sb	a4,0(a5)
	lh	a4,18(sp)
	lw	a5,20(sp)
	srli	a3,a5,31
	add	a5,a3,a5
	srai	a5,a5,1
	bne	a4,a5,.L8
	li	a5,0
	j	.L7
.L8:
	li	a5,1
.L7:
	mv	a0,a5
	lw	ra,44(sp)
	addi	sp,sp,48
	jr	ra
main:
	addi	sp,sp,-16
	sw	ra,12(sp)
	call	TEST_ONE_SIZE_STRING
	call	TEST_TWO_SIZE_STRING
	call	TEST_REVERSE_EVEN_INSIDE_STRING
	call	TEST_REVERSE_ODD_INSIDE_STRING
	call	TEST_REVERSE_EVEN_CHAR_OVERFLOW_INDEX
	call	TEST_REVERSE_ODD_CHAR_OVERFLOW_INDEX
	call	TEST_REVERSE_EVEN_INSIDE_CHAR_OVERFLOW_INDEX
	call	TEST_REVERSE_ODD_INSIDE_CHAR_OVERFLOW_INDEX
	li	a5,0
	mv	a0,a5
	lw	ra,12(sp)
	addi	sp,sp,16
  call extra_tests    # added by Claude
  li  a0, 10
	ecall
strcmp:
	addi	sp,sp,-32
	sw	a0,12(sp)
	sw	a1,8(sp)
	lw	a5,12(sp)
	sw	a5,28(sp)
	lw	a5,8(sp)
	sw	a5,24(sp)
	j	.L12
.L14:
	lw	a5,28(sp)
	addi	a5,a5,1
	sw	a5,28(sp)
	lw	a5,24(sp)
	addi	a5,a5,1
	sw	a5,24(sp)
.L12:
	lw	a5,28(sp)
	lbu	a5,0(a5)
	beq	a5,zero,.L13
	lw	a5,28(sp)
	lbu	a4,0(a5)
	lw	a5,24(sp)
	lbu	a5,0(a5)
	beq	a4,a5,.L14
.L13:
	lw	a5,28(sp)
	lbu	a4,0(a5)
	lw	a5,24(sp)
	lbu	a5,0(a5)
	sgtu	a5,a4,a5
	andi	a5,a5,0xff
	mv	a3,a5
	lw	a5,24(sp)
	lbu	a4,0(a5)
	lw	a5,28(sp)
	lbu	a5,0(a5)
	sgtu	a5,a4,a5
	andi	a5,a5,0xff
	sub	a5,a3,a5
	mv	a0,a5
	addi	sp,sp,32
	jr	ra
strlen:
	addi	sp,sp,-32
	sw	a0,12(sp)
	sw	zero,28(sp)
	j	.L17
.L18:
	lw	a5,28(sp)
	addi	a5,a5,1
	sw	a5,28(sp)
	lw	a5,12(sp)
	addi	a5,a5,1
	sw	a5,12(sp)
.L17:
	lw	a5,12(sp)
	lbu	a5,0(a5)
	bne	a5,zero,.L18
	lw	a5,28(sp)
	mv	a0,a5
	addi	sp,sp,32
	jr	ra
	.data
.LC2:
	.string	"########## TEST_1 ##########"
.LC3:
	.string	"##########SUCCESS!##########"
.LC4:
	.string	"~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
.LC5:
	.string	"@@@@@@@@@@FAILURE!@@@@@@@@@@"
.LC6:
	.string	"############################\n"
.LC0:
	.string	"a"
	.text
TEST_ONE_SIZE_STRING:
	addi	sp,sp,-48
	sw	ra,44(sp)
  la  a5, .LC0
	sh	a5,24(sp)
  la  a5, .LC0
	sh	a5,20(sp)
    la a5, charReverse
	sw	a5,28(sp)
	sh	zero,26(sp)
	addi	a5,sp,24
	sw	a5,8(sp)
	lw	a5,28(sp)
	sw	a5,12(sp)
	lhu	a5,26(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,16(sp)
li a0, 4
la a1, .LC2
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,8
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,8(sp)
	addi	a4,sp,20
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L21
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L22
.L21:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L22:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,44(sp)
	addi	sp,sp,48
	jr	ra
	.data
.LC9:
.string	"########## TEST_2 ##########"
.LC7:
	.string	"ab"
.LC8:
	.string	"ba"
	.text
TEST_TWO_SIZE_STRING:
	addi	sp,sp,-48
	sw	ra,44(sp)
  la  a5,.LC7
  lhu a4, 0(a5)
	sh	a4,20(sp)
	lbu	a5,2(a5)
	sb	a5,22(sp)
  la  a5,.LC8
	lhu	a4,0(a5)
	sh	a4,16(sp)
	lbu	a5,2(a5)
	sb	a5,18(sp)
    la a5, charReverse
	sw	a5,28(sp)
	sh	zero,26(sp)
	addi	a5,sp,20
	sw	a5,4(sp)
	lw	a5,28(sp)
	sw	a5,8(sp)
	lhu	a5,26(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,12(sp)
li a0, 4
la a1, .LC9
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,4
	mv	a0,a5
	addi sp, sp, -4
	sw a0, 0(sp)
	addi sp, sp, -4
	sw ra, 0(sp)
	call	reverse
	lw ra, 0(sp)
	addi sp, sp, 8
	lw	a5,4(sp)
	addi	a4,sp,16
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L24
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L25
.L24:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L25:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,44(sp)
	addi	sp,sp,48
	jr	ra
	.data
.LC12:
	.string	"########## TEST_3 ##########"
.LC10:
	.string	"abcparadigmabc"
.LC11:
	.string	"abcmgidarapabc"
	.text
TEST_REVERSE_EVEN_INSIDE_STRING:
	addi	sp,sp,-80
	sw	ra,76(sp)
    la a5, .LC10
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	sw	a2,40(sp)
	sw	a3,44(sp)
	sw	a4,48(sp)
	lhu	a4,12(a5)
	sh	a4,52(sp)
	lbu	a5,14(a5)
	sb	a5,54(sp)
    la a5, .LC11
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	sw	a2,24(sp)
	sw	a3,28(sp)
	sw	a4,32(sp)
	lhu	a4,12(a5)
	sh	a4,36(sp)
	lbu	a5,14(a5)
	sb	a5,38(sp)
    la a5, charReverse
	sw	a5,60(sp)
	li	a5,3
	sh	a5,58(sp)
	addi	a5,sp,40
	sw	a5,12(sp)
	lw	a5,60(sp)
	sw	a5,16(sp)
	lhu	a5,58(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,20(sp)
li a0, 4
la a1, .LC12
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,12
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,12(sp)
	addi	a4,sp,24
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L27
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L28
.L27:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L28:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,76(sp)
	addi	sp,sp,80
	jr	ra
	.data
.LC15:
	.string	"########## TEST_4 ##########"
.LC13:
	.string	"abcparadigmsabc"
.LC14:
	.string	"abcsmgidarapabc"
	.text
TEST_REVERSE_ODD_INSIDE_STRING:
	addi	sp,sp,-80
	sw	ra,76(sp)
    la a5, .LC13
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	sw	a2,40(sp)
	sw	a3,44(sp)
	sw	a4,48(sp)
	sw	a5,52(sp)
    la a5, .LC14
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	sw	a2,24(sp)
	sw	a3,28(sp)
	sw	a4,32(sp)
	sw	a5,36(sp)
    la a5, charReverse
	sw	a5,60(sp)
	li	a5,3
	sh	a5,58(sp)
	addi	a5,sp,40
	sw	a5,12(sp)
	lw	a5,60(sp)
	sw	a5,16(sp)
	lhu	a5,58(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,20(sp)
li a0, 4
la a1, .LC15
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,12
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,12(sp)
	addi	a4,sp,24
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L30
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L31
.L30:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L31:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,76(sp)
	addi	sp,sp,80
	jr	ra
	.data
.LC16:
	.string	"########## TEST_5 ##########"
.LC1:
	.string "paradigm"
.LC31:
	.string "mgidarap"	
	.text
TEST_REVERSE_EVEN_CHAR_OVERFLOW_INDEX:
	addi	sp,sp,-64
	sw	ra,60(sp)
    la a5, .LC1
	lw	a3,0(a5)
	lw	a4,4(a5)
	sw	a3,32(sp)
	sw	a4,36(sp)
	lbu	a5,8(a5)
	sb	a5,40(sp)
    la a5, .LC31
	lw	a3,0(a5)
	lw	a4,4(a5)
	sw	a3,20(sp)
	sw	a4,24(sp)
	lbu	a5,8(a5)
	sb	a5,28(sp)
    la a5, charReverse
	sw	a5,44(sp)
	li	a5,256
	sh	a5,42(sp)
	addi	a5,sp,32
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	lhu	a5,42(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,16(sp)
li a0, 4
la a1, .LC16
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,8
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,8(sp)
	addi	a4,sp,20
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L33
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L34
.L33:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L34:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,60(sp)
	addi	sp,sp,64
	jr	ra
	.data
.LC17:
	.string	"########## TEST_6 ##########"
.LC32:
	.string "paradigms"
.LC33:
	.string "smgidarap"
	.text
TEST_REVERSE_ODD_CHAR_OVERFLOW_INDEX:
	addi	sp,sp,-64
	sw	ra,60(sp)
    la a5, .LC32
	lw	a3,0(a5)
	lw	a4,4(a5)
	sw	a3,32(sp)
	sw	a4,36(sp)
	lhu	a5,8(a5)
	sh	a5,40(sp)
    la a5, .LC33
	lw	a3,0(a5)
	lw	a4,4(a5)
	sw	a3,20(sp)
	sw	a4,24(sp)
	lhu	a5,8(a5)
	sh	a5,28(sp)
    la a5, charReverse
	sw	a5,44(sp)
	li	a5,256
	sh	a5,42(sp)
	addi	a5,sp,32
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	lhu	a5,42(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,16(sp)
li a0, 4
la a1, .LC17
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,8
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,8(sp)
	addi	a4,sp,20
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L36
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L37
.L36:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L37:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,60(sp)
	addi	sp,sp,64
	jr	ra
	.data
.LC18:
	.string	"########## TEST_7 ##########"
	.text
TEST_REVERSE_EVEN_INSIDE_CHAR_OVERFLOW_INDEX:
	addi	sp,sp,-80
	sw	ra,76(sp)
    la a5, .LC10
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	sw	a2,40(sp)
	sw	a3,44(sp)
	sw	a4,48(sp)
	lhu	a4,12(a5)
	sh	a4,52(sp)
	lbu	a5,14(a5)
	sb	a5,54(sp)
    la a5, .LC11
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	sw	a2,24(sp)
	sw	a3,28(sp)
	sw	a4,32(sp)
	lhu	a4,12(a5)
	sh	a4,36(sp)
	lbu	a5,14(a5)
	sb	a5,38(sp)
    la a5, charReverse
	sw	a5,60(sp)
	li	a5,259
	sh	a5,58(sp)
	addi	a5,sp,40
	sw	a5,12(sp)
	lw	a5,60(sp)
	sw	a5,16(sp)
	lhu	a5,58(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,20(sp)
li a0, 4
la a1, .LC18
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,12
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,12(sp)
	addi	a4,sp,24
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L39
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L40
.L39:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L40:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,76(sp)
	addi	sp,sp,80
	jr	ra
	.data
.LC19:
	.string	"########## TEST_8 ##########"
	.text
TEST_REVERSE_ODD_INSIDE_CHAR_OVERFLOW_INDEX:
	addi	sp,sp,-80
	sw	ra,76(sp)
    la a5, .LC13
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	sw	a2,40(sp)
	sw	a3,44(sp)
	sw	a4,48(sp)
	sw	a5,52(sp)
    la a5, .LC14
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	sw	a2,24(sp)
	sw	a3,28(sp)
	sw	a4,32(sp)
	sw	a5,36(sp)
    la a5, charReverse
	sw	a5,60(sp)
	li	a5,259
	sh	a5,58(sp)
	addi	a5,sp,40
	sw	a5,12(sp)
	lw	a5,60(sp)
	sw	a5,16(sp)
	lhu	a5,58(sp)
	addi	a5,a5,-1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,16
	srai	a5,a5,16
	sh	a5,20(sp)
li a0, 4
la a1, .LC19
ecall
li a0, 11
li a1, 10
ecall
	addi	a5,sp,12
	mv	a0,a5
  addi sp, sp, -4
  sw a0, 0(sp)
  addi sp, sp, -4
  sw ra, 0(sp)
	call	reverse
  lw ra, 0(sp)
  addi sp, sp, 8
	lw	a5,12(sp)
	addi	a4,sp,24
	mv	a1,a4
	mv	a0,a5
	call	strcmp
	mv	a5,a0
	bne	a5,zero,.L42
li a0, 4
la a1, .LC3
ecall
li a0, 11
li a1, 10
ecall
	j	.L43
.L42:
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC5
ecall
li a0, 11
li a1, 10
ecall
li a0, 4
la a1, .LC4
ecall
li a0, 11
li a1, 10
ecall
.L43:
li a0, 4
la a1, .LC6
ecall
li a0, 11
li a1, 10
ecall
	nop
	lw	ra,76(sp)
	addi	sp,sp,80
	jr	ra


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls reverse with the arguments from 4(sp)
extra_call_reverse:
        addi    sp,sp,-12
        sw      ra,8(sp)
        sw      a0,4(sp)
        sw      ra,0(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    reverse
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_reverse_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_reverse_sp_ok:
        lw      ra,8(sp)
        addi    sp,sp,12
        ret

# bool extra_rfn(void *elem): counts the calls with the right argument,
# returns true until extra_calls_left runs out
extra_rfn:
        lw      t0,4(sp)
        la      t1,extra_elem
        la      t2,extra_right_calls
        bne     t0,t1,extra_rfn_wrong
        lw      t3,0(t2)
        addi    t3,t3,1
        sw      t3,0(t2)
extra_rfn_wrong:
        la      t0,extra_calls_left
        lw      t1,0(t0)
        addi    t1,t1,-1
        sw      t1,0(t0)
        mv      a0,x0
        bge     x0,t1,extra_rfn_done
        li      a0,1
extra_rfn_done:
        j       extra_clobber

# prints the name (a0), then result=1 if a1 == a2 and sp was put back, else result=0
extra_check:
        la      t0,extra_sp_bad
        lw      t1,0(t0)
        sw      x0,0(t0)
        xor     t2,a1,a2
        or      t1,t1,t2
        seqz    t1,t1
        mv      a1,a0
        li      a0,4
        ecall
        la      a1,extra_result
        li      a0,4
        ecall
        mv      a1,t1
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        ret

# fills the space under sp and the registers with junk before your function is called,
# so it can't use old values by accident
extra_junk:
        mv      t2,sp
        addi    sp,sp,-256
        mv      t1,sp
        la      t0,extra_junk_word
        lw      t0,0(t0)
extra_junk_loop:
        sw      t0,0(t1)
        addi    t1,t1,4
        blt     t1,t2,extra_junk_loop
        addi    sp,sp,256
        li      x5,88
        li      x6,88
        li      x7,88
        li      x9,88
        li      x11,88
        li      x12,88
        li      x13,88
        li      x14,88
        li      x15,88
        li      x16,88
        li      x17,88
        li      x18,88
        li      x19,88
        li      x20,88
        li      x21,88
        li      x22,88
        li      x23,88
        li      x24,88
        li      x25,88
        li      x26,88
        li      x27,88
        li      x28,88
        li      x29,88
        li      x30,88
        li      x31,88
        li      x10,88
        ret

# a called function can overwrite every register: this one does (a0 is the returned value)
extra_clobber:
        li      x5,88
        li      x6,88
        li      x7,88
        li      x9,88
        li      x11,88
        li      x12,88
        li      x13,88
        li      x14,88
        li      x15,88
        li      x16,88
        li      x17,88
        li      x18,88
        li      x19,88
        li      x20,88
        li      x21,88
        li      x22,88
        li      x23,88
        li      x24,88
        li      x25,88
        li      x26,88
        li      x27,88
        li      x28,88
        li      x29,88
        li      x30,88
        li      x31,88
        ret

extra_tests:
        addi    sp,sp,-4
        sw      ra,0(sp)
        ##################### only the low byte of index is used
        la      t0,extra_elem
        li      t1,517
        sh      t1,8(t0)
        la      t0,extra_calls_left
        li      t1,1
        sw      t1,0(t0)
        la      t0,extra_right_calls
        sw      x0,0(t0)
        la      a0,extra_elem
        call    extra_call_reverse
        la      t0,extra_elem
        lh      a1,8(t0)
        li      a2,6
        la      a0,extra_name_1
        call    extra_check
        ##################### nothing after index is changed
        la      t0,extra_elem
        li      t1,517
        sh      t1,8(t0)
        la      t0,extra_calls_left
        li      t1,1
        sw      t1,0(t0)
        la      t0,extra_right_calls
        sw      x0,0(t0)
        la      a0,extra_elem
        call    extra_call_reverse
        la      t0,extra_after_elem
        lh      a1,0(t0)
        li      a2,777
        la      a0,extra_name_2
        call    extra_check
        ##################### index is negative, 3 calls
        la      t0,extra_elem
        li      t1,-100
        sh      t1,8(t0)
        la      t0,extra_calls_left
        li      t1,3
        sw      t1,0(t0)
        la      t0,extra_right_calls
        sw      x0,0(t0)
        la      a0,extra_elem
        call    extra_call_reverse
        la      t0,extra_elem
        lh      a1,8(t0)
        li      a2,-97
        la      a0,extra_name_3
        call    extra_check
        ##################### rfn is called 3 times with elemReverse
        la      t0,extra_elem
        li      t1,0
        sh      t1,8(t0)
        la      t0,extra_calls_left
        li      t1,3
        sw      t1,0(t0)
        la      t0,extra_right_calls
        sw      x0,0(t0)
        la      a0,extra_elem
        call    extra_call_reverse
        la      t0,extra_right_calls
        lw      a1,0(t0)
        li      a2,3
        la      a0,extra_name_4
        call    extra_check
        lw      ra,0(sp)
        addi    sp,sp,4
        ret

.data
extra_junk_word:
        .word   1482227708
extra_sp:
        .word   0
extra_sp_bad:
        .word   0
extra_result:
        .string " result="
extra_calls_left:
        .word   0
extra_right_calls:
        .word   0
extra_elem:
        .word   0
        .word   extra_rfn
        .half   0
extra_after_elem:
        .half   777
extra_name_1:
        .string "[EXTRA TEST #1: only the low byte of index is used]"
extra_name_2:
        .string "[EXTRA TEST #2: nothing after index is changed]"
extra_name_3:
        .string "[EXTRA TEST #3: index is negative, 3 calls]"
extra_name_4:
        .string "[EXTRA TEST #4: rfn is called 3 times with elemReverse]"
