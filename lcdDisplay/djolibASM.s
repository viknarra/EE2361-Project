.include "xc.inc"

.text
.global _delay_1ms, _delay_1us
    
   
_delay_1ms:
    repeat  #15983
    nop
    return
    
_delay_1us:
    repeat  #15
    nop
    return