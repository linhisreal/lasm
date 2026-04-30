# A divide with nothing cleared in edx.
main:
    movl $7, %eax
    movl $1, %edx
    movl $1, %ecx
    divl %ecx
    ret
