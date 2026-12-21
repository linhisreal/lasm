// Finds Workspace.LasmPart and toggles its Transparency every half second.
    .data
path: .ascii "Workspace.LasmPart"
prop: .ascii "Transparency"
    .align 3
solid: .xword 0
faded: .xword 0x3FE8000000000000

    .text
_start:
    adrp x0, path
    add x0, x0, :lo12:path
    mov x1, #18
    mov x8, #0x1001
    svc #0
    cbz x0, missing
    mov x19, x0
blink:
    adrp x3, faded
    add x3, x3, :lo12:faded
    bl set_transparency
    adrp x3, solid
    add x3, x3, :lo12:solid
    bl set_transparency
    b blink

set_transparency:
    mov x0, x19
    adrp x1, prop
    add x1, x1, :lo12:prop
    mov x2, #12
    mov x8, #0x1003
    svc #0
    mov x0, #500
    mov x8, #0x1000
    svc #0
    ret

missing:
    mov x0, #1
    mov x8, #93
    svc #0
