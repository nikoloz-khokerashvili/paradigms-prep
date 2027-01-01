.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

########## YOUR CODE STARTS HERE ##########
off_piste:
#  int off_piste(Ski *ski) {
#    if (ski->style == 0) {
#        return -1;
#    } else {
#        return ski->boots[1] + *((char *)ski->bindings + 1);
#    }
#  }
########## implement off_piste here ##########
    # write your solution here


start_skiing:
#  short start_skiing(Ski *skis, short people, Trail trail) {
#    int result = 0;
#    for (int i = 0; i < people; i++) {
#        result += skis[i].radius + trail(skis + i);
#    }
#    return result;
#  }
########## implement start_skiing here ##########
    # write your solution here

########## YOUR CODE ENDS   HERE ##########

call_off_piste:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        lw      a0,-20(s0)

        addi    sp,sp,-8
        sw      ra,4(sp)
        sw      a0,0(sp)
        call    off_piste
        lw      ra,4(sp)
        addi    sp,sp,8

        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
call_start_skiing:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        sw      a2,-28(s0)
        lw      a5,-24(s0)
        slli    a5,a5,16
        srai    a5,a5,16

        addi    sp,sp,-14
        sw      ra,10(sp)
        sw      a0,0(sp)
        sh      a1,4(sp)
        sw      a2,6(sp)
        call    start_skiing
        lw      ra,10(sp)
        addi    sp,sp,14

        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
red_trail:
        lw      t0,0(sp)
        lw      t1,0(t0)
        lw      t2,8(t0)
        lb      t2,0(t2)
        li      t3,88
        li      t4,88
        li      t5,88
        li      t6,88
        li      a1,88
        li      a2,88
        li      a3,88
        li      a4,88
        li      a5,88
        li      a6,88
        li      a7,88
        add     a0,t1,t2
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
bindings_0:
        .byte   100
        .byte   50
ski_0:
        .word   100
        .word   200
        .word   bindings_0
        .half   0
        .byte   0
bindings_1:
        .byte   10
        .byte   25
ski_1:
        .word   500
        .word   300
        .word   bindings_1
        .half   0
        .byte   1
bindings_2:
        .byte   5
        .byte   15
ski_2:
        .word   -100
        .word   150
        .word   bindings_2
        .half   0
        .byte   1
bindings_3:
        .byte   20
        .byte   30
ski_3:
        .word   10
        .word   20
        .word   bindings_3
        .half   5
        .byte   1
bindings_4:
        .byte   15
        .byte   25
ski_4:
        .word   30
        .word   40
        .word   bindings_4
        .half   10
        .byte   1
bindings_5:
        .byte   8
        .byte   12
ski_5:
        .word   50
        .word   60
        .word   bindings_5
        .half   15
        .byte   1
bindings_6:
        .byte   1
        .byte   2
ski_6:
        .word   100
        .word   200
        .word   bindings_6
        .half   50
        .byte   1
bindings_7:
        .byte   3
        .byte   4
ski_7:
        .word   300
        .word   400
        .word   bindings_7
        .half   100
        .byte   1
bindings_8:
        .byte   0
        .byte   0
ski_8:
        .word   30000
        .word   0
        .word   bindings_8
        .half   10000
        .byte   1
.LC0:
        .string "[OFF_PISTE TEST #1] result="
        .string ""
.LC1:
        .string "[OFF_PISTE TEST #2] result="
        .string ""
.LC2:
        .string "[OFF_PISTE TEST #3] result="
        .string ""
.LC3:
        .string "[START_SKIING TEST #1] result="
        .string ""
.LC4:
        .string "[START_SKIING TEST #2] result="
        .string ""
.LC5:
        .string "[START_SKIING TEST #3] result="
        .string ""
.LC6:
        .string "[START_SKIING TEST #4] result="
        .string ""
.text
main:   
        addi    sp,sp,-96
        sw      ra,92(sp)
        sw      s0,88(sp)
        addi    s0,sp,96
        la      a5,ski_3
        lw      a2,0(a5)
        lw      a3,4(a5)
        lw      a4,8(a5)
        lh      a6,12(a5)
        lb      a7,14(a5)
        sw      a2,-64(s0)
        sw      a3,-60(s0)
        sw      a4,-56(s0)
        sh      a6,-52(s0)
        sb      a7,-50(s0)
        la      a5,ski_4
        lw      a2,0(a5)
        lw      a3,4(a5)
        lw      a4,8(a5)
        lh      a6,12(a5)
        lb      a7,14(a5)
        sw      a2,-49(s0)
        sw      a3,-45(s0)
        sw      a4,-41(s0)
        sh      a6,-37(s0)
        sb      a7,-35(s0)
        la      a5,ski_5
        lw      a2,0(a5)
        lw      a3,4(a5)
        lw      a4,8(a5)
        lh      a6,12(a5)
        lb      a7,14(a5)
        sw      a2,-34(s0)
        sw      a3,-30(s0)
        sw      a4,-26(s0)
        sh      a6,-22(s0)
        sb      a7,-20(s0)
        la      a5,ski_6
        lw      a2,0(a5)
        lw      a3,4(a5)
        lw      a4,8(a5)
        lh      a6,12(a5)
        lb      a7,14(a5)
        sw      a2,-95(s0)
        sw      a3,-91(s0)
        sw      a4,-87(s0)
        sh      a6,-83(s0)
        sb      a7,-81(s0)
        la      a5,ski_7
        lw      a2,0(a5)
        lw      a3,4(a5)
        lw      a4,8(a5)
        lh      a6,12(a5)
        lb      a7,14(a5)
        sw      a2,-80(s0)
        sw      a3,-76(s0)
        sw      a4,-72(s0)
        sh      a6,-68(s0)
        sb      a7,-66(s0)
        #################### OFF_PISTE TEST 1
        la      a5,.LC0
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,ski_0
        call    call_off_piste
        mv      a5,a0
        addi    a5,a5,1
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        #################### OFF_PISTE TEST 2
        la      a5,.LC1
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,ski_1
        call    call_off_piste
        mv      a5,a0
        addi    a5,a5,-325
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        #################### OFF_PISTE TEST 3
        la      a5,.LC2
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,ski_2
        call    call_off_piste
        mv      a5,a0
        addi    a5,a5,-165
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### START_SKIING TEST 1
        la      a5,.LC3
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-64
        la      a2,red_trail
        li      a1,1
        mv      a0,a4
        call    call_start_skiing
        mv      a5,a0
        addi    a5,a5,-35
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### START_SKIING TEST 2
        la      a5,.LC4
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-95
        la      a2,red_trail
        li      a1,2
        mv      a0,a4
        call    call_start_skiing
        mv      a5,a0
        addi    a5,a5,-554
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### START_SKIING TEST 3
        la      a5,.LC5
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-64
        la      a2,red_trail
        li      a1,3
        mv      a0,a4
        call    call_start_skiing
        mv      a5,a0
        addi    a5,a5,-163
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### START_SKIING TEST 4
        # 10000 + (30000 + 0) = 40000; (short)40000 = -25536.
        # Compare the full return register to check truncation and sign extension.
        la      a1,.LC6
        li      a0,4
        call    ecall
        la      a0,ski_8
        li      a1,1
        la      a2,red_trail
        call    call_start_skiing
        li      a5,-25536
        sub     a5,a0,a5
        seqz    a5,a5
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        li      a5,0
        mv      a0,a5
        lw      ra,92(sp)
        lw      s0,88(sp)
        addi    sp,sp,96
        call extra_tests    # added by Claude
        li      a0,10
        call    ecall


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls off_piste with the arguments from 0(sp)
extra_call_off_piste:
        addi    sp,sp,-8
        sw      ra,4(sp)
        sw      a0,0(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    off_piste
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_off_piste_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_off_piste_sp_ok:
        lw      ra,4(sp)
        addi    sp,sp,8
        ret

# calls start_skiing with the arguments from 0(sp)
extra_call_start_skiing:
        addi    sp,sp,-14
        sw      ra,10(sp)
        sw      a0,0(sp)
        sh      a1,4(sp)
        sw      a2,6(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    start_skiing
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_start_skiing_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_start_skiing_sp_ok:
        lw      ra,10(sp)
        addi    sp,sp,14
        ret

# int extra_trail(Ski *ski): returns ski->boots[0]
extra_trail:
        lw      t0,0(sp)
        lw      a0,0(t0)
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
        ##################### off_piste with negative numbers
        la      a0,extra_ski
        call    extra_call_off_piste
        mv      a1,a0
        li      a2,-100003
        la      a0,extra_name_1
        call    extra_check
        ##################### start_skiing, people = 0
        la      a0,extra_skis
        li      a1,0
        la      a2,extra_trail
        call    extra_call_start_skiing
        mv      a1,a0
        li      a2,0
        la      a0,extra_name_2
        call    extra_check
        ##################### start_skiing, trail overwrites every register
        la      a0,extra_skis
        li      a1,3
        la      a2,extra_trail
        call    extra_call_start_skiing
        mv      a1,a0
        li      a2,229
        la      a0,extra_name_3
        call    extra_check
        ##################### start_skiing, people = -2
        la      a0,extra_skis
        li      a1,-2
        la      a2,extra_trail
        call    extra_call_start_skiing
        mv      a1,a0
        li      a2,0
        la      a0,extra_name_4
        call    extra_check
        ##################### start_skiing, people = 257
        la      a0,extra_many_skis
        li      a1,257
        la      a2,extra_trail
        call    extra_call_start_skiing
        mv      a1,a0
        li      a2,1234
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
extra_bindings:
        .byte   7,-3
extra_ski:
        .word   1000,-100000
        .word   extra_bindings
        .half   0
        .byte   1
extra_skis:
        .word   -100,500
        .word   extra_bindings
        .half   -5
        .byte   1
        .word   20,500
        .word   extra_bindings
        .half   10
        .byte   1
        .word   4,500
        .word   extra_bindings
        .half   300
        .byte   0
extra_many_skis:
        .space  3840
        .word   1000,0,0
        .half   234
        .byte   1
extra_name_1:
        .string "[EXTRA TEST #1: off_piste with negative numbers]"
extra_name_2:
        .string "[EXTRA TEST #2: start_skiing, people = 0]"
extra_name_3:
        .string "[EXTRA TEST #3: start_skiing, trail overwrites every register]"
extra_name_4:
        .string "[EXTRA TEST #4: start_skiing, people = -2]"
extra_name_5:
        .string "[EXTRA TEST #5: start_skiing, people = 257]"
