#include <xc.h>
#include "winc1500_api.h"
#include <stdio.h>
#include <p24Fxxxx.h>

void m2mStub_EintEnable(void) {
//    EX_INT4_InterruptEnable();
    _INT1IF = 0;
}

void m2mStub_EintDisable(void) {
//    EX_INT4_InterruptDisable();
    _INT1IF = 1;
}
