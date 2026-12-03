// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    mov x3, #0

search:
    cmp x3, x1
    b.hs found
    ldr x4, [x0, x3, lsl #3]
    cmp x4, x2
    b.ge found
    add x3, x3, #1
    b search

found:
    mov x0, x3
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
