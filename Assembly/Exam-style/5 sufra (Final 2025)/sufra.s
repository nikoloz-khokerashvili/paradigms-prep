.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

########## YOUR CODE STARTS HERE ##########
count_wine:
#  int count_wine(Sufra *table) {
#    return table->wine[0] + ((Sufra *)((table->friends)[1]))->wine[2];
#  }
########## implement count_wine here ##########
    # write your solution here


feast:
#  int feast(Sufra *grandmas, short friends, int (*count)(Sufra *)) {
#    int result = 0;
#    while (friends > 0) {
#        result += *(grandmas->piglet[2]) + grandmas->satsivi;
#        friends--;
#    }
#    result += count(grandmas);
#    return result;
#  }
########## implement feast here ##########
    # write your solution here

########## YOUR CODE ENDS   HERE ##########


call_count_wine:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        lw      a0,-20(s0)

        addi    sp,sp,-8
        sw      ra,0(sp)
        sw      a0,4(sp) 
        call    count_wine
        lw      ra,0(sp)
        addi    sp,sp,8

        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
call_feast_wine:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        sw      a2,-28(s0)
        lw      a5,-24(s0)

        addi    sp,sp,-14
        sw      ra,0(sp)
        sw      a0,4(sp)
        sh      a1,8(sp)
        sw      a2,10(sp)
        call    feast
        lw      ra,0(sp)
        addi    sp,sp,14
        
        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
count: 
        lw t0, 4(sp)    
        lh t1, 4(t0)    
        lw t2, 10(t0)   
        lb t2, 0(t2)    
        lw t3, 26(t0)   
        lw t3, 0(t3)
        lw t3, 6(t3)
        li t4, 88
        li t5, 88
        li t6, 88
        li a1, 88
        li a2, 88
        li a3, 88
        li a4, 88
        li a5, 88
        li a6, 88
        li a7, 88
        add a0, t1, t2
        add a0, a0, t3
        ret
ecall:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        lw      a5,-20(s0)
        mv      a0,a5
        lw      a5,-24(s0)
        mv      a1,a5
        ecall
        nop
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
.data
friend_0:
        .half   0
        .half   0
        .half   232
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
table_arr_0:
        .word   0
        .word   friend_0
table_0:
        .half   743
        .half   0
        .half   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   table_arr_0
friend_1:
        .half   0
        .half   0
        .half   6134
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
table_arr_1:
        .word   0
        .word   friend_1
table_1:
        .half   -4312
        .half   0
        .half   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   table_arr_1
friend_2:
        .half   0
        .half   0
        .half   -24
        .word   12618
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
friend_3:
        .half   0
        .half   0
        .half   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
        .word   0
friend_arr_0:
        .word   friend_3
        .word   friend_1
        .word   friend_0
.LC_ZERO:
        .byte   0
        .byte   0
grandmas_0:
        .half   0
        .half   0
        .half   0
        .word   0
        .word   .LC_ZERO
        .word   .LC_ZERO
        .word   .LC_ZERO
        .word   .LC_ZERO
        .word   friend_arr_0
friend_arr_1:
        .word   friend_1
        .word   friend_2
        .word   friend_0
        .word   friend_3
        .word   friend_0
.LC0:
        .string "good"
.LC1:
        .string "luck"
.LC2:
        .string "on"
.LC3:
        .string "finals"
grandmas_1:
        .half   -15204
        .half   0
        .half   0
        .word   29797
        .word   .LC0
        .word   .LC1
        .word   .LC2
        .word   .LC3
        .word   friend_arr_1
friend_arr_2:
        .word   friend_2
        .word   friend_1
        .word   friend_2
.LC4:
        .string "merry"
.LC5:
        .string "christmas"
.LC6:
        .string "happy"
.LC7:
        .string "new year"
grandmas_2:
        .half   -6971
        .half   232
        .half   1257
        .word   12115
        .word   .LC4
        .word   .LC5
        .word   .LC6
        .word   .LC7
        .word   friend_arr_2
.LC8:
        .string "[COUNT_WINE TEST #1] result="
        .string ""
.LC9:
        .string "[COUNT_WINE TEST #2] result="
        .string ""
.LC10:
        .string "[FEAST TEST #1] result="
        .string ""
.LC11:
        .string "[FEAST TEST #2] result="
        .string ""
.LC12:
        .string "[FEAST TEST #3] result="
        .string ""
.text
main:
        addi    sp,sp,-16
        sw      ra,12(sp)
        sw      s0,8(sp)
        addi    s0,sp,16
        #################### COUNT_WINE TEST 1
        la      a1,.LC8
        li      a0,4
        call    ecall
        la      a0,table_0
        call    call_count_wine
        mv      a5,a0
        addi    a5,a5,-975
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        #################### COUNT_WINE TEST 2
        la      a1,.LC9
        li      a0,4
        call    ecall
        la      a0,table_1
        call    call_count_wine
        mv      a5,a0
        addi    a5,a5,-1822
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall

        ##################### FEAST TEST 1
        la      a1,.LC10
        li      a0,4
        call    ecall
        la      a2,count
        li      a1,3
        la      a0,grandmas_0
        call    call_feast_wine
        mv      a5,a0
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### FEAST TEST 2
        la      a1,.LC11
        li      a0,4
        call    ecall
        la      a2,count
        li      a1,5
        la      a0,grandmas_1
        call    call_feast_wine
        mv      a4,a0
        li      a5,-151552
        addi    a5,a5,1909
        add     a5,a4,a5
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### FEAST TEST 3
        la      a1,.LC12
        li      a0,4
        call    ecall
        la      a2,count
        li      a1,132
        la      a0,grandmas_2
        call    call_feast_wine
        mv      a4,a0
        li      a5,-1626112
        addi    a5,a5,-780
        add     a5,a4,a5
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall

        li      a5,0
        mv      a0,a5
        lw      ra,12(sp)
        lw      s0,8(sp)
        addi    sp,sp,16        
        call extra_tests    # added by Claude
        li      a0,10
        call    ecall


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls count_wine with the arguments from 4(sp)
extra_call_count_wine:
        addi    sp,sp,-12
        sw      ra,8(sp)
        sw      a0,4(sp)
        sw      ra,0(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    count_wine
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_count_wine_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_count_wine_sp_ok:
        lw      ra,8(sp)
        addi    sp,sp,12
        ret

# calls feast with the arguments from 4(sp)
extra_call_feast:
        addi    sp,sp,-18
        sw      ra,14(sp)
        sw      a0,4(sp)
        sh      a1,8(sp)
        sw      a2,10(sp)
        sw      ra,0(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    feast
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_feast_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_feast_sp_ok:
        lw      ra,14(sp)
        addi    sp,sp,18
        ret

# int extra_count(Sufra *table): returns table->satsivi
extra_count:
        lw      t0,4(sp)
        lw      a0,6(t0)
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
        ##################### count_wine with negative numbers
        la      a0,extra_sufra
        call    extra_call_count_wine
        mv      a1,a0
        li      a2,-34
        la      a0,extra_name_1
        call    extra_check
        ##################### feast, friends = 0
        la      a0,extra_sufra
        li      a1,0
        la      a2,extra_count
        call    extra_call_feast
        mv      a1,a0
        li      a2,-100000
        la      a0,extra_name_2
        call    extra_check
        ##################### feast, friends = -3
        la      a0,extra_sufra
        li      a1,-3
        la      a2,extra_count
        call    extra_call_feast
        mv      a1,a0
        li      a2,-100000
        la      a0,extra_name_3
        call    extra_check
        ##################### feast with negative numbers
        la      a0,extra_sufra
        li      a1,2
        la      a2,extra_count
        call    extra_call_feast
        mv      a1,a0
        li      a2,-300014
        la      a0,extra_name_4
        call    extra_check
        ##################### feast, friends = 300
        la      a0,extra_sufra
        li      a1,300
        la      a2,extra_count
        call    extra_call_feast
        mv      a1,a0
        li      a2,-30102100
        la      a0,extra_name_5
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
extra_piglets:
        .byte   11
extra_piglets_1:
        .byte   -7,13,14
extra_friend:
        .half   500,600,-24
        .word   0,0,0,0,0,0
extra_friends:
        .word   extra_sufra,extra_friend
extra_sufra:
        .half   -10,20,30
        .word   -100000
        .word   extra_piglets,extra_piglets,extra_piglets_1,extra_piglets
        .word   extra_friends
extra_name_1:
        .string "[EXTRA TEST #1: count_wine with negative numbers]"
extra_name_2:
        .string "[EXTRA TEST #2: feast, friends = 0]"
extra_name_3:
        .string "[EXTRA TEST #3: feast, friends = -3]"
extra_name_4:
        .string "[EXTRA TEST #4: feast with negative numbers]"
extra_name_5:
        .string "[EXTRA TEST #5: feast, friends = 300]"
