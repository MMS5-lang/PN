start:
    ldi R16, 66
    ldi R17, 78
inner:
    dec R16
    nop
    brne inner
outer:
    dec R17
    brne outer
rjmp start