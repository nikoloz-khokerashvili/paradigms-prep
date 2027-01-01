.text
# CALLS MAIN FUNCTION; DO NOT REMOVE
call main

########## YOUR CODE STARTS HERE ##########
studentScore:
#  short studentScore(Course *course, int studentIndex, int defaultScore) {
#    int result = 0;
#    short scores[4];
#    if (((Student *)(course->students[studentIndex]->name))->addScores((void *)scores, 4) >= 40) {
#        result += scores[0] * course->credits;
#    } else {
#        result = defaultScore;
#    }
#    return result;
#  }
########## implement studentScore here ##########
    # write your solution here

########## YOUR CODE ENDS   HERE ##########

# calls studentScore(a0, a1, a2) with the arguments from 0(sp)
call_student_score:
        addi    sp,sp,-16
        sw      ra,12(sp)
        sw      a0,0(sp)
        sw      a1,4(sp)
        sw      a2,8(sp)
        la      t0,entry_sp
        sw      sp,0(t0)
        # junk under sp: a local that is never set reads 0x58585858, not 0
        addi    sp,sp,-128
        li      t0,0x58585858
        mv      t1,sp
        addi    t2,sp,128
junk_loop:
        sw      t0,0(t1)
        addi    t1,t1,4
        blt     t1,t2,junk_loop
        addi    sp,sp,128
        call    studentScore
        # sp must be back where it was: if not, put it back and return a wrong answer
        la      t0,entry_sp
        lw      t0,0(t0)
        beq     sp,t0,sp_ok
        mv      sp,t0
        li      a0,-12345
sp_ok:
        lw      ra,12(sp)
        addi    sp,sp,16
        ret

# the addScores functions: short f(void *scores, int n)
# each fills scores[0..3] (t0, then t1 three times) and returns t2
scores_pass:
        li      t0,7
        li      t1,100
        li      t2,50
        j       fill_scores
scores_fail:
        li      t0,11
        li      t1,1
        li      t2,39
        j       fill_scores
scores_exactly_40:
        li      t0,9
        li      t1,-1
        li      t2,40
        j       fill_scores
scores_negative:
        li      t0,-3
        li      t1,5
        li      t2,120
        j       fill_scores
scores_big:
        li      t0,200
        li      t1,3
        li      t2,41
        j       fill_scores
scores_wrong:
        li      t0,1000
        li      t1,1000
        li      t2,45
        j       fill_scores
fill_scores:
        lw      t3,0(sp)
        lw      t4,4(sp)
        li      t5,4
        bne     t4,t5,bad_call
        # scores must be in studentScore's frame: above our arguments, below studentScore's
        addi    t5,sp,8
        blt     t3,t5,bad_call
        la      t5,entry_sp
        lw      t5,0(t5)
        addi    t6,t3,8
        blt     t5,t6,bad_call
        sh      t0,0(t3)
        sh      t1,2(t3)
        sh      t1,4(t3)
        sh      t1,6(t3)
        mv      a0,t2
        j       clobber
bad_call:
        li      a0,-1000
clobber:
        li      t0,88
        li      t1,88
        li      t2,88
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
        ret

# prints "[STUDENT_SCORE TEST #...] result=" (a0) then 1 if a1 == a2, else 0
check:
        mv      t0,a1
        mv      t1,a2
        mv      a1,a0
        li      a0,4
        ecall
        sub     a1,t0,t1
        seqz    a1,a1
        li      a0,1
        ecall
        li      a1,10
        li      a0,11
        ecall
        ret

.data
entry_sp:
        .word   0

# Course:  name 0, credits 4, studentsNumber 6, students 8 (12 bytes)
# Student: name 0, freeCredits 4, grades 6, addScores 10 (14 bytes)
# studentScore reads a student's name as a Student, so after each name's
# 10 bytes (the name and zeros) comes the addScores it calls. The student's own addScores is scores_wrong.

name_nino:
        .string "Nino"
        .byte   0,0,0,0,0
        .word   scores_pass
student_nino:
        .word   name_nino
        .half   12
        .word   0
        .word   scores_wrong
students_1:
        .word   student_nino
course_1:
        .word   course_name_1
        .half   6
        .half   1
        .word   students_1

name_luka:
        .string "Luka"
        .byte   0,0,0,0,0
        .word   scores_fail
student_luka:
        .word   name_luka
        .half   0
        .word   0
        .word   scores_wrong
name_ana:
        .string "Ana"
        .byte   0,0,0,0,0,0
        .word   scores_exactly_40
student_ana:
        .word   name_ana
        .half   30
        .word   0
        .word   scores_wrong
name_saba:
        .string "Saba"
        .byte   0,0,0,0,0
        .word   scores_negative
student_saba:
        .word   name_saba
        .half   5
        .word   0
        .word   scores_wrong
students_2:
        .word   student_luka
        .word   student_ana
        .word   student_saba
course_2:
        .word   course_name_2
        .half   5
        .half   3
        .word   students_2

name_mari:
        .string "Mari"
        .byte   0,0,0,0,0
        .word   scores_big
student_mari:
        .word   name_mari
        .half   1
        .word   0
        .word   scores_wrong
students_3:
        .word   student_mari
course_3:
        .word   course_name_3
        .half   300
        .half   1
        .word   students_3

course_name_1:
        .string "Paradigms"
course_name_2:
        .string "Algorithms"
course_name_3:
        .string "Compilers"
.LC1:
        .string "[STUDENT_SCORE TEST #1] result="
.LC2:
        .string "[STUDENT_SCORE TEST #2] result="
.LC3:
        .string "[STUDENT_SCORE TEST #3] result="
.LC4:
        .string "[STUDENT_SCORE TEST #4] result="
.LC5:
        .string "[STUDENT_SCORE TEST #5] result="
.LC6:
        .string "[STUDENT_SCORE TEST #6] result="

.text
main:
        ##################### TEST 1: addScores returns 50 >= 40: scores[0] * credits = 7 * 6
        la      a0,course_1
        li      a1,0
        li      a2,-1
        call    call_student_score
        mv      a1,a0
        li      a2,42
        la      a0,.LC1
        call    check
        ##################### TEST 2: returns 39 < 40: defaultScore
        la      a0,course_2
        li      a1,0
        li      a2,25
        call    call_student_score
        mv      a1,a0
        li      a2,25
        la      a0,.LC2
        call    check
        ##################### TEST 3: returns exactly 40, the second student: 9 * 5
        la      a0,course_2
        li      a1,1
        li      a2,25
        call    call_student_score
        mv      a1,a0
        li      a2,45
        la      a0,.LC3
        call    check
        ##################### TEST 4: the third student, a negative score: -3 * 5
        la      a0,course_2
        li      a1,2
        li      a2,25
        call    call_student_score
        mv      a1,a0
        li      a2,-15
        la      a0,.LC4
        call    check
        ##################### TEST 5: 200 * 300 = 60000, (short)60000 = -5536
        la      a0,course_3
        li      a1,0
        li      a2,0
        call    call_student_score
        mv      a1,a0
        li      a2,-5536
        la      a0,.LC5
        call    check
        ##################### TEST 6: defaultScore 70000, (short)70000 = 4464
        la      a0,course_2
        li      a1,0
        li      a2,70000
        call    call_student_score
        mv      a1,a0
        li      a2,4464
        la      a0,.LC6
        call    check
        call extra_tests    # added by Claude
        li      a0,10
        ecall


.text
### EXTRA TESTS, DO NOT CHANGE THEM ###
# These tests were generated by Claude. They check what the tests above don't.

# calls studentScore with the arguments from 0(sp)
extra_call_studentScore:
        addi    sp,sp,-16
        sw      ra,12(sp)
        sw      a0,0(sp)
        sw      a1,4(sp)
        sw      a2,8(sp)
        la      t0,extra_sp
        sw      sp,0(t0)
        call    extra_junk
        call    studentScore
        la      t0,extra_sp
        lw      t0,0(t0)
        beq     sp,t0,extra_call_studentScore_sp_ok
        mv      sp,t0
        la      t0,extra_sp_bad
        li      t1,1
        sw      t1,0(t0)
extra_call_studentScore_sp_ok:
        lw      ra,12(sp)
        addi    sp,sp,16
        ret

# short extra_add_scores(void *scores, int n): scores[0] = -7, the others are 100, returns 50
extra_add_scores:
        lw      t0,0(sp)
        lw      t1,4(sp)
        li      t2,4
        li      a0,0
        bne     t1,t2,extra_add_scores_done
        li      t1,-7
        sh      t1,0(t0)
        li      t1,100
        sh      t1,2(t0)
        sh      t1,4(t0)
        sh      t1,6(t0)
        li      a0,50
extra_add_scores_done:
        j       extra_clobber
extra_wrong:
        li      a0,0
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
        ##################### studentIndex = 70000
        la      t0,extra_course
        la      t1,extra_students
        li      t2,280000
        sub     t1,t1,t2
        sw      t1,8(t0)
        la      a0,extra_course
        li      a1,70000
        li      a2,5
        call    extra_call_studentScore
        mv      a1,a0
        li      a2,-42
        la      a0,extra_name_1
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
extra_name:
        .string "Lasha"
        .byte   0,0,0,0
        .word   extra_add_scores
extra_student:
        .word   extra_name
        .half   1
        .word   0
        .word   extra_wrong
extra_students:
        .word   extra_student
extra_course:
        .word   extra_name
        .half   6
        .half   1
        .word   0
extra_name_1:
        .string "[EXTRA TEST #1: studentIndex = 70000]"
