# exit: 3
main:
    pushq %rbp
    movq %rsp, %rbp
    movl $1, %edi
    call add_two
    popq %rbp
    ret

add_two:
    pushq %rbx
    call add_one
    movq %rax, %rdi
    call add_one
    popq %rbx
    ret

add_one:
    leaq 1(%rdi), %rax
    ret
