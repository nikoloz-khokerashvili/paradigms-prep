.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

###############################################################

###############################################################

##### YOUR CODE STARTS HERE ######
StructSum:
#  int StructSum(int num, PopulateFn popFn) {
#    Data d;
#    popFn(num, &d);
#    return d.c + d.s[0] + d.s[0] + d.s[1] + d.i;
#  }
########## implement StructSum here ##########
    # write your solution here

#######  YOUR CODE ENDS HERE  ######






### TEST CODE BELOW ###
### TEST CODE BELOW ###
### gcc generated test code. not meant to be read: ###
populate_threes:
	lw x13, 0(sp)
	lw x10, 4(sp)
	addi x11, x13, 3
	la x15, .LC6
	lb x17, 0(x15)
	add x16, x10, x17
	sb x11, 0(x16)
	lb x17, 1(x15)
	add x16, x10, x17
	sh x11, 0(x16)
	lb x17, 2(x15)
	add x16, x10, x17
	sh x11, 0(x16)
	lb x17, 3(x15)
	add x16, x10, x17
	sw x11, 0(x16)
	li x3, 0
	li x4, 0
	li x5, 0
	li x6, 0
	li x7, 0
	li x8, 0
	li x9, 0
	li x10, 0
	li x11, 0
	li x12, 0
	li x13, 0
	li x14, 0
	li x15, 0
	li x16, 0
	li x17, 0
	li x18, 0
	li x19, 0
	li x20, 0
	li x21, 0
	li x22, 0
	li x23, 0
	li x24, 0
	li x25, 0
	li x26, 0
	li x27, 0
	li x28, 0
	li x29, 0
	li x30, 0
	li x31, 0
	ret

populate_2pows:
	lw x13, 0(sp)
	lw x10, 4(sp)
	addi x11, x13, 2
	la x15, .LC6
	lb x17, 0(x15)
	add x16, x10, x17
	sb x11, 0(x16)
	addi x11, x13, 4
	lb x17, 1(x15)
	add x16, x10, x17
	sh x11, 0(x16)
	addi x11, x13, 8
	lb x17, 2(x15)
	add x16, x10, x17
	sh x11, 0(x16)
	addi x11, x13, 16
	lb x17, 3(x15)
	add x16, x10, x17
	sw x11, 0(x16)
	li x3, 0
	li x4, 0
	li x5, 0
	li x6, 0
	li x7, 0
	li x8, 0
	li x9, 0
	li x10, 0
	li x11, 0
	li x12, 0
	li x13, 0
	li x14, 0
	li x15, 0
	li x16, 0
	li x17, 0
	li x18, 0
	li x19, 0
	li x20, 0
	li x21, 0
	li x22, 0
	li x23, 0
	li x24, 0
	li x25, 0
	li x26, 0
	li x27, 0
	li x28, 0
	li x29, 0
	li x30, 0
	li x31, 0
	ret
main:
        addi    sp,sp,-64
        sw      ra,60(sp)
        sw      s0,56(sp)
        addi    s0,sp,64
        sw      a0,-52(s0)
        sw      a1,-56(s0)
        la    a1, populate_threes
        li      a0,0
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-20(s0)
        la    a5, .LC0
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-20(s0)
        addi    a5,a5,-15
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        la    a1, populate_threes
        li      a0,1
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-24(s0)
        la    a5, .LC1
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-24(s0)
        addi    a5,a5,-20
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        la    a1, populate_threes
        li      a0,-1
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-28(s0)
        la    a5, .LC2
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-28(s0)
        addi    a5,a5,-10
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        la    a1, populate_2pows
        li      a0,0
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-32(s0)
        la    a5, .LC3
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-32(s0)
        addi    a5,a5,-34
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        la    a1, populate_2pows
        li      a0,1
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-36(s0)
        la    a5, .LC4
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-36(s0)
        addi    a5,a5,-39
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        la    a1, populate_2pows
        li      a0,-1
		  addi sp, sp, -8
		  sw a0, 0(sp)
		  sw a1, 4(sp)
        call    StructSum
		  addi sp, sp, 8
        sw      a0,-40(s0)
        la    a5, .LC5
        mv      a1,a5
        li      a0,4
        ecall
        lw      a5,-40(s0)
        addi    a5,a5,-29
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        li      a5,0
        mv      a0,a5
        lw      ra,60(sp)
        lw      s0,56(sp)
        addi    sp,sp,64
		  call extra_tests    # added by Claude
		  li a0, 10
		  ecall
        jr      ra

.data
.LC0:
        .string "[TEST #1] StructSum( 0, fill_with_threes)  test_result="
        .string ""
.LC1:
        .string "[TEST #2] StructSum( 1, fill_with_threes)  test_result="
        .string ""
.LC2:
        .string "[TEST #3] StructSum(-1, fill_with_threes)  test_result="
        .string ""
.LC3:
        .string "[TEST #4] StructSum( 0, fill_with_2pows)   test_result="
        .string ""
.LC4:
        .string "[TEST #5] StructSum( 1, fill_with_2pows)   test_result="
        .string ""
.LC5:
        .string "[TEST #6] StructSum(-1, fill_with_2pows)   test_result="
        .string ""
.LC6:
        .word 84082944


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls StructSum with the arguments from 0(sp)
extra_call_StructSum:
        addi    sp,sp,-12
        sw      ra,8(sp)
        sw      a0,0(sp)
        sw      a1,4(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    StructSum
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_StructSum_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_StructSum_sp_ok:
        lw      ra,8(sp)
        addi    sp,sp,12
        ret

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

extra_tests:
        addi    sp,sp,-4
        sw      ra,0(sp)
        ##################### negative numbers
        li      a0,-20
        la      a1,populate_2pows
        call    extra_call_StructSum
        mv      a1,a0
        li      a2,-66
        la      a0,extra_name_1
        call    extra_check
        ##################### big numbers
        li      a0,70000
        la      a1,populate_2pows
        call    extra_call_StructSum
        mv      a1,a0
        li      a2,83538
        la      a0,extra_name_2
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
extra_name_1:
        .string "[EXTRA TEST #1: negative numbers]"
extra_name_2:
        .string "[EXTRA TEST #2: big numbers]"
