.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Variant 2: X = 52, Y = 18, C = X + Y = 70

.data
.balign 4
A:
    .space 4            @ 4 bytes for A
B:
    .space 4            @ 4 bytes for B
C:
    .space 4            @ 4 bytes for the sum

.text
.type main, %function
.thumb_func
main:
    ldr r0, =A          @ R0 = address of A
    mov r1, #52         @ R1 = X = 52
    str r1, [r0]        @ A = 52, bytes 34 00 00 00

    ldr r0, =B          @ R0 = address of B
    mov r1, #18         @ R1 = Y = 18
    str r1, [r0]        @ B = 18, bytes 12 00 00 00

    ldr r0, =A
    ldr r1, [r0]        @ R1 = contents of A = 52
    ldr r0, =B
    ldr r2, [r0]        @ R2 = contents of B = 18
    add r3, r1, r2      @ R3 = 52 + 18 = 70 (0x46)
    ldr r0, =C          @ R0 = address of C
    str r3, [r0]        @ C = 70, bytes 46 00 00 00

stop:
    nop
    b stop
.size main, .-main
