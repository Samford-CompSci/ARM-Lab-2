// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    cmp x1, x2
    b.hs done

copy_backward:
    sub x2, x2, #1
    ldr x3, [x0, x2, lsl #3]
    add x4, x2, #1
    str x3, [x0, x4, lsl #3]
    cmp x2, x1
    b.hi copy_backward

done:
    ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits
