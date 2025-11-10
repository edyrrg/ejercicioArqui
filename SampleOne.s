.section .data
    msg: .asciz "Hola Mundo\n"
    len_msg = . - msg

.section .text
.global _start

_start:
    mov x0, #1                  // file descriptor 1 is stdout
    ldr x1, =msg                // pointer to the message
    ldr x2, =len_msg            // length of the message
    mov x8, #64                 // syscall: write
    svc 0                       // make syscall

    mov x0, #0                  // exit code 0
    mov x8, #93                 // syscall: exit
    svc 0                       // make syscall
