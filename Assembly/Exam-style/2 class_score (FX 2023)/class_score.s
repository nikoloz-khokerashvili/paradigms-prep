.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main



#####      SOLUTION         ######
ClassScore:
##### YOUR CODE STARTS HERE ######
#  int ClassScore(Submission *s, int n) {
#    int total_class_score = 0;
#    for (int i = 0; i < n; i++) {
#        if (s[i].late_by_hours < 5) {
#            total_class_score += s[i].score;
#        } else {
#            // 50% penalty on very late HW
#            total_class_score += (s[i].score + 1) / 2;
#        }
#    }
#    return total_class_score;
#  }
########## implement ClassScore here ##########
    # write your solution here

#######  YOUR CODE ENDS HERE  ######





### TEST CODE BELOW ###
### TEST CODE BELOW ###
### gcc generated test code. not meant to be read: ###


call_ClassScore:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        lw      a1,-24(s0)
        lw      a0,-20(s0)
        addi    sp,sp,-32
        sw      a0,0(sp)
        sw      a1,4(sp)
        call    ClassScore
        addi    sp,sp,32
        mv      a5,a0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra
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
in0:
        .byte   1
        .byte   1,0
        .byte   57,48,0,0
in1:
        .byte   1
        .byte   100,0
        .byte   57,48,0,0
in2:
        .byte   1
        .byte   0,0
        .byte   1,0,0,0
        .byte   2
        .byte   1,0
        .byte   2,0,0,0
        .byte   3
        .byte   2,0
        .byte   3,0,0,0
        .byte   3
        .byte   4,0
        .byte   0,0,0,0
in3:
        .byte   1
        .byte   5,0
        .byte   10,0,0,0
        .byte   2
        .byte   5,0
        .byte   21,0,0,0
        .byte   3
        .byte   5,0
        .byte   30,0,0,0
        .byte   6
        .byte   5,0
        .byte   40,0,0,0
in4:
        .byte   1
        .byte   1,0
        .byte   5,0,0,0
        .byte   2
        .byte   2,0
        .byte   8,0,0,0
        .byte   3
        .byte   4,0
        .byte   12,0,0,0
        .byte   6
        .byte   5,0
        .byte   232,3,0,0
        .byte   5
        .byte   6,0
        .byte   249,1,0,0
        .byte   4
        .byte   7,0
        .byte   123,0,0,0
        .byte   4
        .byte   8,0
        .byte   0,0,0,0
in5:
        .byte   1
        .byte   1,0
        .byte   242,3,0,0
        .byte   2
        .byte   8,0
        .byte   250,1,0,0
        .byte   3
        .byte   4,0
        .byte   13,0,0,0
        .byte   6
        .byte   5,0
        .byte   232,3,0,0
        .byte   5
        .byte   2,0
        .byte   0,0,0,0
        .byte   4
        .byte   1,0
        .byte   1,0,0,0
in6:
        .byte   1
        .byte   4,0
        .byte   242,3,0,0
        .byte   2
        .byte   4,0
        .byte   250,1,0,0
        .byte   3
        .byte   4,0
        .byte   13,0,0,0
        .byte   4
        .byte   5,0
        .byte   232,3,0,0
        .byte   5
        .byte   5,0
        .byte   11,0,0,0
        .byte   6
        .byte   5,0
        .byte   21,0,0,0
        .byte   7
        .byte   16,0
        .byte   20,0,0,0
        .byte   8
        .byte   5,0
        .byte   12,0,0,0
        .byte   9
        .byte   5,0
        .byte   210,4,0,0
.LC0:
        .byte   91,84,69,83,84,32,35,49,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC1:
        .byte   91,84,69,83,84,32,35,50,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC2:
        .byte   91,84,69,83,84,32,35,51,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC3:
        .byte   91,84,69,83,84,32,35,52,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC4:
        .byte   91,84,69,83,84,32,35,53,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC5:
        .byte   91,84,69,83,84,32,35,54,93,32,114,101,115,117,108,116,61,0
        .byte   0
.LC6:
        .byte   91,84,69,83,84,32,35,55,93,32,114,101,115,117,108,116,61,0
        .byte   0
.text
main:
        addi    sp,sp,-32
        sw      ra,28(sp)
        sw      s0,24(sp)
        addi    s0,sp,32
        sw      a0,-20(s0)
        sw      a1,-24(s0)
        la      a5,.LC0
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,1
        la      a0,in0
        call    call_ClassScore
        mv      a4,a0
        li      a5,-12288
        addi    a5,a5,-57
        add     a5,a4,a5
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC1
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,1
        la      a0,in1
        call    call_ClassScore
        mv      a4,a0
        li      a5,-8192
        addi    a5,a5,2019
        add     a5,a4,a5
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC2
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,4
        la      a0,in2
        call    call_ClassScore
        mv      a5,a0
        addi    a5,a5,-6
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC3
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,4
        la      a0,in3
        call    call_ClassScore
        mv      a5,a0
        addi    a5,a5,-51
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC4
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,7
        la      a0,in4
        call    call_ClassScore
        mv      a5,a0
        addi    a5,a5,-840
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC5
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,6
        la      a0,in5
        call    call_ClassScore
        mv      a5,a0
        addi    a5,a5,-1777
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        la      a5,.LC6
        mv      a1,a5
        li      a0,4
        call    ecall
        li      a1,9
        la      a0,in6
        call    call_ClassScore
        mv      a4,a0
        li      a5,-4096
        addi    a5,a5,1417
        add     a5,a4,a5
        seqz    a5,a5
        andi    a5,a5,0xff
        mv      a1,a5
        li      a0,1
        call    ecall
        li      a1,10
        li      a0,11
        call    ecall
        call extra_tests    # added by Claude
        li      a1,0
        li      a0,10
        call    ecall
        li      a5,0
        mv      a0,a5
        lw      ra,28(sp)
        lw      s0,24(sp)
        addi    sp,sp,32
        jr      ra


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls ClassScore with the arguments from 0(sp)
extra_call_ClassScore:
        addi    sp,sp,-12
        sw      ra,8(sp)
        sw      a0,0(sp)
        sw      a1,4(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    ClassScore
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_ClassScore_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_ClassScore_sp_ok:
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
        ##################### n = 0
        la      a0,extra_submissions
        li      a1,0
        call    extra_call_ClassScore
        mv      a1,a0
        li      a2,0
        la      a0,extra_name_1
        call    extra_check
        ##################### late_by_hours is negative
        la      a0,extra_submissions
        li      a1,1
        call    extra_call_ClassScore
        mv      a1,a0
        li      a2,100
        la      a0,extra_name_2
        call    extra_check
        ##################### (score + 1) / 2 when it is negative
        la      a0,extra_late
        li      a1,1
        call    extra_call_ClassScore
        mv      a1,a0
        li      a2,-1
        la      a0,extra_name_3
        call    extra_check
        ##################### big scores
        la      a0,extra_big
        li      a1,3
        call    extra_call_ClassScore
        mv      a1,a0
        li      a2,150006
        la      a0,extra_name_4
        call    extra_check
        ##################### n = 300
        la      a0,extra_many
        li      a1,300
        call    extra_call_ClassScore
        mv      a1,a0
        li      a2,77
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
extra_submissions:
        .byte   1
        .half   -3
        .word   100
extra_late:
        .byte   2
        .half   256
        .word   -4
extra_big:
        .byte   1
        .half   0
        .word   100000
        .byte   1
        .half   5
        .word   100001
        .byte   1
        .half   0
        .word   5
extra_many:
        .space  2093
        .byte   1
        .half   0
        .word   77
extra_name_1:
        .string "[EXTRA TEST #1: n = 0]"
extra_name_2:
        .string "[EXTRA TEST #2: late_by_hours is negative]"
extra_name_3:
        .string "[EXTRA TEST #3: (score + 1) / 2 when it is negative]"
extra_name_4:
        .string "[EXTRA TEST #4: big scores]"
extra_name_5:
        .string "[EXTRA TEST #5: n = 300]"
