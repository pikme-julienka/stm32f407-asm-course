.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Variant 2: copy numbers into result in reverse order
@ numbers = [10, 20, 30, 40, 50] -> result = [50, 40, 30, 20, 10]

.data
.balign 4
numbers:
    .word 10, 20, 30, 40, 50    @ A, B, C, D, E, 4 bytes each
.balign 4
result:
    .space 20                   @ 5 words, filled by the program

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers    @ R0 = base of numbers
    ldr r1, =result     @ R1 = base of result

    ldr r2, [r0, #16]   @ R2 = numbers[4] = 50
    str r2, [r1, #0]    @ result[0] = 50
    ldr r3, [r0, #12]   @ R3 = numbers[3] = 40
    str r3, [r1, #4]    @ result[1] = 40
    ldr r4, [r0, #8]    @ R4 = numbers[2] = 30
    str r4, [r1, #8]    @ result[2] = 30
    ldr r5, [r0, #4]    @ R5 = numbers[1] = 20
    str r5, [r1, #12]   @ result[3] = 20
    ldr r6, [r0, #0]    @ R6 = numbers[0] = 10
    str r6, [r1, #16]   @ result[4] = 10

stop:
    nop
    b stop
.size main, .-main
