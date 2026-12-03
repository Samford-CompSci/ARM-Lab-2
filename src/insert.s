// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]

    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3

    mov x2, x22
    bl find_position
    mov x23, x0

    cmp x23, x20
    b.hs check_capacity
    ldr x9, [x19, x23, lsl #3]
    cmp x9, x22
    b.eq duplicate

check_capacity:
    cmp x20, x21
    b.hs full

    mov x0, x19
    mov x1, x23
    mov x2, x20
    bl shift_right

    str x22, [x19, x23, lsl #3]
    add x0, x20, #1
    b done

duplicate:
    mov x0, #-1
    b done

full:
    mov x0, #-2

done:
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
