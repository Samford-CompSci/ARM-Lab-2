// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]

    ldr x19, =demo_array
    ldr x20, =demo_length
    ldr x20, [x20]
    ldr x21, =demo_capacity
    ldr x21, [x21]

    mov x0, x19
    mov x1, x20
    mov x2, x21
    mov x3, #5
    bl insert

    ldr x9, =demo_length
    str x0, [x9]
    mov x20, x0

    mov x0, x19
    mov x1, x20
    mov x2, #0
    bl delete

    ldr x9, =demo_length
    str x0, [x9]
    mov x0, #0

    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
