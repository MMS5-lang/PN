/*
MainLoop:
    LDI R25, 2
    RCALL DelayInMs
    RJMP MainLoop

DelayInMs:
LOOP0:
    STS 0x60, R25
    RCALL DelayOneMs
    LDS R25, 0x60
    DEC R25
    BRNE LOOP0
RET

DelayOneMs:
    PUSH R24
    PUSH R25
    LDI R24, $CE
    LDI R25, $07
LOOP1:
    SBIW R25:R24, 1
    BRNE LOOP1
    POP R25
    POP R24
RET
*/

MainLoop:
    LDI R16, LOW(2)
    LDI R17, HIGH(2)
    RCALL DelayInMs
    RJMP MainLoop

DelayInMs:
    PUSH R25
    MOV R25, R16
LOOP0:
    RCALL DelayOneMs
    DEC R25
    BRNE LOOP0
    POP R25
RET

DelayOneMs:
    PUSH R24
    PUSH R25
    LDI R24, LOW(1998)
    LDI R25, HIGH(1998)
LOOP1:
    SBIW R25:R24, 1
    BRNE LOOP1
    POP R25
    POP R24
RET





