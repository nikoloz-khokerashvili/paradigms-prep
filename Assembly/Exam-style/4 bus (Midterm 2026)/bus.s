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
        call extra_tests    # added by Claude
        li      a0,10
        call    ecall


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls late with the arguments from 0(sp)
extra_call_late:
        addi    sp,sp,-8
        sw      ra,4(sp)
        sw      a0,0(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    late
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_late_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_late_sp_ok:
        lw      ra,4(sp)
        addi    sp,sp,8
        ret

# calls timetable with the arguments from 0(sp)
extra_call_timetable:
        addi    sp,sp,-16
        sw      ra,12(sp)
        sw      a0,0(sp)
        sw      a1,4(sp)
        sw      a2,8(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    timetable
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_timetable_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_timetable_sp_ok:
        lw      ra,12(sp)
        addi    sp,sp,16
        ret

# int extra_ride(Bus *bus): returns bus->stops[0] * 1000
extra_ride:
        lw      t0,0(sp)
        lh      a0,1(t0)
        li      t1,1000
        mul     a0,a0,t1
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
        ##################### late with negative numbers
        la      a0,extra_bus
        call    extra_call_late
        mv      a1,a0
        li      a2,99700
        la      a0,extra_name_1
        call    extra_check
        ##################### timetable, count = 0
        la      a0,extra_buses
        li      a1,0
        la      a2,extra_ride
        call    extra_call_timetable
        mv      a1,a0
        li      a2,0
        la      a0,extra_name_2
        call    extra_check
        ##################### timetable, ride overwrites every register
        la      a0,extra_buses
        li      a1,3
        la      a2,extra_ride
        call    extra_call_timetable
        mv      a1,a0
        li      a2,-29536
        la      a0,extra_name_3
        call    extra_check
        ##################### timetable, count = 259 and the answer does not fit in a short
        la      a0,extra_many_buses
        li      a1,259
        la      a2,extra_ride
        call    extra_call_timetable
        mv      a1,a0
        li      a2,60000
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
extra_delays:
        .word   100000
extra_delays_1:
        .word   50,60
extra_bus:
        .byte   -1
        .half   1,2,-300
        .word   extra_delays_1
extra_buses:
        .byte   1
        .half   40,900,800
        .word   extra_delays
        .byte   1
        .half   -5,900,800
        .word   extra_delays
        .byte   1
        .half   1,900,800
        .word   extra_delays
extra_many_buses:
        .space  2816
        .byte   1
        .half   30,0,0
        .word   0
        .byte   1
        .half   20,0,0
        .word   0
        .byte   1
        .half   10,0,0
        .word   0
extra_name_1:
        .string "[EXTRA TEST #1: late with negative numbers]"
extra_name_2:
        .string "[EXTRA TEST #2: timetable, count = 0]"
extra_name_3:
        .string "[EXTRA TEST #3: timetable, ride overwrites every register]"
extra_name_4:
        .string "[EXTRA TEST #4: timetable, count = 259 and the answer does not fit in a short]"
