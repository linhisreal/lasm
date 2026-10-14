# exit: 42
main:
    mov w1, #-5
    cmp w1, #3
    mov w2, #42
    mov w3, #7
    csel w0, w2, w3, lt
    ret
