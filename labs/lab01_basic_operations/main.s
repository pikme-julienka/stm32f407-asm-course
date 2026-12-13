        .syntax unified
        .cpu cortex-m4
        .thumb

        .section .text
        .global main
        .type main, %function
        .thumb_func

@ Variant 2: A = 52, B = 18
main:
        mov     r0, #52        @ R0 = A = 52 (0x34)
        mov     r1, #18        @ R1 = B = 18 (0x12)

        add     r2, r0, r1     @ R2 = A + B = 70 (0x46)
        sub     r3, r0, r1     @ R3 = A - B = 34 (0x22)

stop:
        nop
        b       stop

.size main, .-main
