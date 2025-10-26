ldi R16, 8
ldi R17, 205
outer:
    nop
inner:
    dec R17
    brne outer
    dec R16
    brne inner
    break