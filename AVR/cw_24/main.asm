MainLoop:
    LDI R25, 3
    rcall DelayInMs
    rjmp MainLoop

DelayOneMs:
    LDI R24, $CE
    LDI R25, $07
LOOP1: 
    SBIW R25:R24, 1
    BRCC LOOP1
RET

DelayInMs:
LOOP0:
    PUSH R25
    RCALL DelayOneMs
    POP R25
    DEC R25
    BRNE LOOP0
RET
