MainLoop:
    LDI R20, 2
    rcall DelayOneMs
    rjmp MainLoop

DelayOneMs:
    LDI R24, $CE
    LDI R25, $07
LOOP1: 
    SBIW R25:R24, 1
    BRCC LOOP1
ret

DelayInMs:
LOOP0: 
    DEC R20
    LDI R24, $CE
    LDI R25, $07
LOOP1: 
    SBIW R25:R24, 1
    BRCC LOOP1
    TST R20
    BRNE LOOP0
ret

