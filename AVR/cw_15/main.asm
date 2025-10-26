ldi R16, 10
ldi R17, 193
outer:
    nop
inner:
    dec R17
    brne outer
    dec R16
    brne inner
    break