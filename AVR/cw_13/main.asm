/* 1
start:
ldi R20, 5
nocarry:
    dec R20
    brbc 1, nocarry
rjmp start
*/
/*
main:
    ldi R20, 10
    ; Cycles = (R20 * 5)
nocarry:
    dec R20
    nop
    nop
    brbc 1, nocarry
    rjmp main
*/


main:
    ldi R20, 10
    ; Cycles = (R20 * 5) + 5
nocarry:
    dec R20
    nop
    nop
    brbc 1, nocarry
    nop
    nop
    nop
    nop
    nop
    rjmp main


