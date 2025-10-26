MainLoop:
    rcall Delay
    rjmp MainLoop


DelayNCycles:
    nop 
    nop 
    nop 
ret 


Delay:
LDI R20, 1
LOOP0: DEC R20
       LDI R24, $CE
       LDI R25, $07
LOOP1: SBIW R25:R24, 1
       BRCC LOOP1
       TST R20
       BRNE LOOP0
ret