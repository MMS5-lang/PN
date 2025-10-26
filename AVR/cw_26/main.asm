MainLoop:
    LDI R25, 12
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
    STS 0x60, R24
    STS 0x61, R25
    LDI R24, $CE
    LDI R25, $07
LOOP1:
    SBIW R25:R24, 1
    BRNE LOOP1
    LDS R24, 0x60
    LDS R25, 0x61
RET