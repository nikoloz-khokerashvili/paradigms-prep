# Handout 16, pages 11-12: pointers and typecasts (Muppets).
# Run: java -jar ../venus.jar muppets.s
# main is ready. Muppets below it is empty: we write it in class.

.data
ret_msg:  .string "Muppets returned bert.age as a char: 300 -> "
den_msg:  .string "f.denominator after the call = "

.text
# main makes a fraction f = {1, 7} and bert = {300, 5, (struct person *)&f},
# then calls Muppets(bert, NULL).
#
#   main's frame   offset
#   f.denominator     4
#   f.numerator       0   <- sp
main:
    addi sp, sp, -8        # struct fraction f
    li   x10, 1
    sw   x10, 0(sp)        # f.numerator = 1
    li   x10, 7
    sw   x10, 4(sp)        # f.denominator = 7
    mv   x11, sp           # x11 = &f

    addi sp, sp, -16       # Muppets' parameters: bert (12 bytes) and ernie (4)
    sw   x0, 12(sp)        # ernie = NULL (Muppets overwrites it anyway)
    sw   x11, 8(sp)        # bert.next = &f, a fraction pretending to be a person
    li   x10, 5
    sw   x10, 4(sp)        # bert.id = 5
    li   x10, 300
    sw   x10, 0(sp)        # bert.age = 300
    addi sp, sp, -4        # CALL <Muppets>
    sw   ra, 0(sp)
    call Muppets
    lw   ra, 0(sp)
    addi sp, sp, 4
    addi sp, sp, 16        # pop Muppets' parameters

    # print what Muppets returned, and f.denominator
    mv   x12, x10          # keep the result: printing needs x10
    la   x11, ret_msg
    li   x10, 4
    ecall
    mv   x11, x12
    li   x10, 1
    ecall
    li   x11, '\n'
    li   x10, 11
    ecall
    la   x11, den_msg
    li   x10, 4
    ecall
    lw   x11, 4(sp)
    li   x10, 1
    ecall
    li   x11, '\n'
    li   x10, 11
    ecall

    addi sp, sp, 8         # pop f
    li   x10, 10
    ecall


# struct person {
#     int age, id;
#     struct person *next;
# };
#
# static char Muppets(struct person bert, struct person *ernie)
# {
#     struct person **oscar;
#
#     ((struct fraction *)bert.next)->denominator = 0;
#     ernie = &bert;
#     oscar = &ernie;
#     (**oscar).next = ernie;
#     return bert.age;
# }
Muppets:
########## implement Muppets here ##########
    # write your solution here
