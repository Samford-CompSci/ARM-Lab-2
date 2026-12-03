// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]

    mov x19, x0
    mov x20, x1
    mov x21, x2

    mov x2, x21
    bl find_position
    mov x22, x0

    cmp x22, x20
    b.hs missing
    ldr x9, [x19, x22, lsl #3]
    cmp x9, x21
    b.ne missing

    mov x0, x19
    add x1, x22, #1
    mov x2, x20
    bl shift_left


    sub x0, x20, #1
    b done

missing:
    mov x0, #-1

done:
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret


.size delete, .-delete
.section .note.GNU-stack,"",@progbits
