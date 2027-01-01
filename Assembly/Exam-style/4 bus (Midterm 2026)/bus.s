.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

########## YOUR CODE STARTS HERE ##########
late:
#  int late(Bus *bus) {
#    return bus->stops[2] + bus->delays[bus->line];
#  }
########## implement late here ##########
    # write your solution here


timetable:
#  int timetable(Bus *buses, int count, Ride ride) {
#    int total = 0;
#    for (int i = 0; i < count; i++) {
#        short minutes = (short)ride(buses + i);
#        total += minutes;
#    }
#    return total;
#  }
########## implement timetable here ##########
    # write your solution here

########## YOUR CODE ENDS   HERE ##########

call_late:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        lw      a0,-20(s0)

        addi    sp,sp,-4
        sw      a0,0(sp)
        call    late
        addi    sp,sp,4

        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
call_timetable:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        sw      a2,-28(s0)

        addi    sp,sp,-12
        sw      a0,0(sp)
        sw      a1,4(sp)
        sw      a2,8(sp)
        call    timetable
        addi    sp,sp,12

        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
night_ride:
        lw      t0,0(sp)
        lh      t1,1(t0)
        li      t2,1000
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
        mul     a0,t1,t2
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
delays_0:
        .word   3
        .word   5
        .word   9
bus_0:
        .byte   0
        .half   1
        .half   2
        .half   7
        .word   delays_0
delays_1:
        .word   1
        .word   2
        .word   30
bus_1:
        .byte   2
        .half   4
        .half   4
        .half   20
        .word   delays_1
delays_2:
        .word   7
        .word   100
        .word   0
bus_2:
        .byte   1
        .half   0
        .half   0
        .half   -4
        .word   delays_2
bus_3:
        .byte   1
        .half   5
        .half   0
        .half   0
        .word   delays_0
bus_4:
        .byte   2
        .half   40
        .half   0
        .half   0
        .word   delays_1
bus_5:
        .byte   1
        .half   2
        .half   0
        .half   0
        .word   delays_2
bus_6:
        .byte   0
        .half   3
        .half   0
        .half   0
        .word   delays_0
bus_7:
        .byte   2
        .half   70
        .half   0
        .half   0
        .word   delays_1
.LC0:
        .string "[LATE TEST #1] result="
        .string ""
.LC1:
        .string "[LATE TEST #2] result="
        .string ""
.LC2:
        .string "[LATE TEST #3] result="
        .string ""
.LC3:
        .string "[TIMETABLE TEST #1] result="
        .string ""
.LC4:
        .string "[TIMETABLE TEST #2] result="
        .string ""
.LC5:
        .string "[TIMETABLE TEST #3] result="
        .string ""
.text
main:
        addi    sp,sp,-80
        sw      ra,76(sp)
        sw      s0,72(sp)
        addi    s0,sp,80
        la      a5,bus_3
        lb      a2,0(a5)
        lh      a3,1(a5)
        lh      a4,3(a5)
        lh      a6,5(a5)
        lw      a7,7(a5)
        sb      a2,-48(s0)
        sh      a3,-47(s0)
        sh      a4,-45(s0)
        sh      a6,-43(s0)
        sw      a7,-41(s0)
        la      a5,bus_4
        lb      a2,0(a5)
        lh      a3,1(a5)
        lh      a4,3(a5)
        lh      a6,5(a5)
        lw      a7,7(a5)
        sb      a2,-37(s0)
        sh      a3,-36(s0)
        sh      a4,-34(s0)
        sh      a6,-32(s0)
        sw      a7,-30(s0)
        la      a5,bus_5
        lb      a2,0(a5)
        lh      a3,1(a5)
        lh      a4,3(a5)
        lh      a6,5(a5)
        lw      a7,7(a5)
        sb      a2,-26(s0)
        sh      a3,-25(s0)
        sh      a4,-23(s0)
        sh      a6,-21(s0)
        sw      a7,-19(s0)
        la      a5,bus_6
        lb      a2,0(a5)
        lh      a3,1(a5)
        lh      a4,3(a5)
        lh      a6,5(a5)
        lw      a7,7(a5)
        sb      a2,-70(s0)
        sh      a3,-69(s0)
        sh      a4,-67(s0)
        sh      a6,-65(s0)
        sw      a7,-63(s0)
        la      a5,bus_7
        lb      a2,0(a5)
        lh      a3,1(a5)
        lh      a4,3(a5)
        lh      a6,5(a5)
        lw      a7,7(a5)
        sb      a2,-59(s0)
        sh      a3,-58(s0)
        sh      a4,-56(s0)
        sh      a6,-54(s0)
        sw      a7,-52(s0)
        #################### LATE TEST 1
        la      a5,.LC0
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,bus_0
        call    call_late
        mv      a5,a0
        addi    a5,a5,-10
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        #################### LATE TEST 2
        la      a5,.LC1
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,bus_1
        call    call_late
        mv      a5,a0
        addi    a5,a5,-50
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        #################### LATE TEST 3
        la      a5,.LC2
        mv      a1,a5
        li      a0,4
        call    ecall
        la      a0,bus_2
        call    call_late
        mv      a5,a0
        addi    a5,a5,-96
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### TIMETABLE TEST 1
        la      a5,.LC3
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-48
        la      a2,night_ride
        li      a1,1
        mv      a0,a4
        call    call_timetable
        mv      a5,a0
        li      a4,5000
        sub     a5,a5,a4
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### TIMETABLE TEST 2
        la      a5,.LC4
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-70
        la      a2,night_ride
        li      a1,2
        mv      a0,a4
        call    call_timetable
        mv      a5,a0
        li      a4,7464
        sub     a5,a5,a4
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        ##################### TIMETABLE TEST 3
        la      a5,.LC5
        mv      a1,a5
        li      a0,4
        call    ecall
        addi    a4,s0,-48
        la      a2,night_ride
        li      a1,3
        mv      a0,a4
        call    call_timetable
        mv      a5,a0
        li      a4,-18536
        sub     a5,a5,a4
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
        lw      ra,76(sp)
        lw      s0,72(sp)
        addi    sp,sp,80
        li      a0,10
        call    ecall
