.include "xc.inc"

.text
.global _delay_1ms_asm, _delay_1us
    
   
_delay_1ms_asm:
    repeat  #15983
    nop
    return
    
_delay_1us:
    repeat  #15
    nop
    return