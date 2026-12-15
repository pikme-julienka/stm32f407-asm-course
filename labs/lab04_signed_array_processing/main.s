.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Variant 2: negative_sum + positive_count * 8

.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values       @ R0 = pointer to the first signed byte
    mov r1, #9            @ R1 = remaining count
    mov r3, #0            @ R3 = negative_sum
    mov r4, #0            @ R4 = positive_count

loop:
    ldrsb r2, [r0]        @ R2 = current value, sign-extended
    cmp r2, #0
    beq next_element      @ zero: neither positive nor negative
    blt is_negative       @ signed: value < 0
    add r4, r4, #1        @ value > 0: positive_count += 1
    b next_element
is_negative:
    add r3, r3, r2        @ negative_sum += value
next_element:
    add r0, r0, #1        @ next byte
    subs r1, r1, #1
    bne loop
    @ here R3 = -56 (negative_sum), R4 = 4

    lsl r5, r4, #3        @ R5 = positive_count * 8 = 32
    add r3, r3, r5        @ R3 = result = -56 + 32 = -24 (0xFFFFFFE8)

stop:
    nop
    b stop
.size main, .-main
