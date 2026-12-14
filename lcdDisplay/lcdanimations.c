#include <xc.h>
#include <p24FJ64GA002.h>

#include "djolib.h"

const long IDLETIME1 = 360000;      //LookAround end
const long IDLETIME2 = 600000;      //Drowsy end
const long IDLETIME3 = 1200000;     //Sleeping end
const long IDLETIME4 = 1265000;     //WakeUp end


void delay_us(unsigned int us) {
    while (us--) {
        delay_1us();
    }
}

void printNeutralFace(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(1,2);         //Eyebrows
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    lcd_setCursor(6,2);         
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    
    lcd_setCursor(2,1);         //Eyes
    lcd_printChar(0x1F);
    lcd_setCursor(7,1);         
    lcd_printChar(0x1F);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xBB);
}

void printLookRight(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,2);         //Eyebrows
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    lcd_setCursor(6,2);         
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    
    lcd_setCursor(1,1);         //Eyes
    lcd_printChar(0x1F);
    lcd_setCursor(6,1);         
    lcd_printChar(0x1F);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xBB);
}

void printLookLeft(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,2);         //Eyebrows
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_setCursor(6,2);         
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    
    lcd_setCursor(3,1);         //Eyes
    lcd_printChar(0x1F);
    lcd_setCursor(8,1);         
    lcd_printChar(0x1F);
    
    lcd_setCursor(5,0);         //Mouth
    lcd_printChar(0xBB);
}

void lookAroundAnim() {             //idleTime 0 : 360,000
    long idleCount = state & 0x0FFFFFFF;
    char animState = (state & 0x30000000) >> 28;
    
    switch(animState) {
        case (0):          //Neutral
            if (idleCount == 1) {
                lcd_clrDisplay();
                printNeutralFace();
            }
            if (idleCount == 180000) state ^= 0x10000000;
            break;
            
        case (1):          //LookRight
            if (idleCount == 180001) {
                lcd_clrDisplay();
                printLookRight();
            }
            if (idleCount >= 220000) state ^= 0x30000000;
            break;
            
        case (2):          //LookLeft
            if (idleCount == 220001) {
                lcd_clrDisplay();
                printLookLeft();
            }
            if (idleCount >= 260000) state ^= 0x10000000;
            break;
            
        case (3):          //Neutral
            if (idleCount == 260001) {
                lcd_clrDisplay();
                printNeutralFace();
            }
            if (idleCount >= IDLETIME1) state ^= 0x30000000;
            break;
    }
}

void printDrowsy1(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(1,2);         //Eyebrows
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_setCursor(7,2);         
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    
    lcd_setCursor(2,1);         //Eyes
    lcd_printChar(0x1F);
    lcd_setCursor(7,0);         
    lcd_printChar(0x1F);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xBB);
}

void printDrowsy2(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(1,2);         //Eyebrows
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_setCursor(7,2);         
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    
    lcd_setCursor(2,0);         //Eyes
    lcd_printChar(0xD0);
    lcd_setCursor(7,0);         
    lcd_printChar(0xD0);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xBB);
}

void printDrowsy3(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,0);         //Eyes
    lcd_printChar(0x2D);
    lcd_setCursor(7,0);         
    lcd_printChar(0x2D);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xDD);
}

void drowsyAnim(void) {             //idleTime 360,001 : 600,001
    long idleCount = state & 0x0FFFFFFF;
    char animState = (state & 0x30000000) >> 28;
    
    switch(animState) {
        case (0):          //Drop Left Eye
            if (idleCount == IDLETIME1 + 1) {
                lcd_clrDisplay();
                printDrowsy1();
            }
            if (idleCount == IDLETIME1 + 80000) state ^= 0x10000000;
            break;
            
        case (1):          //Eyelids droop
            if (idleCount == IDLETIME1 + 80001) {
                lcd_clrDisplay();
                printDrowsy2();
            }
            if (idleCount >= IDLETIME1 + 160000) state ^= 0x30000000;
            break;
            
        case (2):          //Eyes shut
            if (idleCount == IDLETIME1 + 160001) {
                lcd_clrDisplay();
                printDrowsy3();
            }
            if (idleCount >= IDLETIME2) state ^= 0x20000000;
            break;
    }
}

void printSleepy1(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,0);         //Eyes
    lcd_printChar(0x2D);
    lcd_setCursor(7,0);         
    lcd_printChar(0x2D);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xDD);
    
    lcd_setCursor(4,0);         //Mouth + Z
    lcd_printChar(0x7A);
    lcd_printChar(0xBB);
}

void printSleepy2(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,0);         //Eyes
    lcd_printChar(0x2D);
    lcd_setCursor(7,0);         
    lcd_printChar(0x2D);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0xDD);
    
    lcd_setCursor(4,0);         //Mouth + Z
    lcd_printChar(0x7A);
    lcd_printChar(0xDD);
    
    lcd_setCursor(3,1);         //Z
    lcd_printChar(0x7A);
}

void sleepingAnim(void) {           //idleTime 600,001 : 1,300,000
    long idleCount = state & 0x0FFFFFFF;
    char animState = (state & 0x30000000) >> 28;
    
    switch(animState) {
        case (0):          //Drop Left Eye
            if ((idleCount % 50000) == 1) {
                lcd_clrDisplay();
                printSleepy1();
                state ^= 0x10000000;
            }
            break;
            
        case (1):          //Eyelids droop
            if ((idleCount % 50000) == 1) {
                lcd_clrDisplay();
                printSleepy2();
                state ^= 0x10000000;
            }
            break;
    }
}

void printWoken(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(2,2);         //Eyebrows
    lcd_printChar(0xFB);
    lcd_printChar(0xC4);
    lcd_setCursor(6,2);         
    lcd_printChar(0xC4);
    lcd_printChar(0x2F);
    
    lcd_setCursor(2,1);         //Eyes
    lcd_printChar(0xFD);
    lcd_printChar(0x4F);
    lcd_setCursor(6,1);         
    lcd_printChar(0x4F);
    lcd_printChar(0xFF);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0x1D);
    lcd_printChar(0x1E);
}

void wakeUpAnim(void) {
    printWoken();
}

void printAngryFace(void) {
    lcd_setDisplay(0x17);       //set display 3 Line, middle big
    
    lcd_setCursor(3,2);         //Eyebrows
    lcd_printChar(0x2F);
    lcd_setCursor(6,2);         
    lcd_printChar(0xFB);
    
    lcd_setCursor(2,1);         //Eyes
    lcd_printChar(0x1F);
    lcd_setCursor(7,1);         
    lcd_printChar(0x1F);
    
    lcd_setCursor(4,0);         //Mouth
    lcd_printChar(0x16);
    lcd_printChar(0x17);
}

/*State bits:
    [31:30] status:             [00] = idle,        [01] = driving
    [29:28] animState:          [00] = neutral,     [01] = lookRight,   [10] = lookLeft
    [27:0]  idleCount:          used for timing idle animations                         */
void printFace(void) {
    delay_us(1);
    long idleCount = state & 0x0FFFFFFF;
    char status = (state & 0xC0000000) >> 30;
    
    switch (status) {
        case (0):          //idle
            if (idleCount <= IDLETIME1) {
                lookAroundAnim();
            }
            else if (idleCount <= IDLETIME2) {
                drowsyAnim();
            }
            else if (idleCount <= IDLETIME3) {
                sleepingAnim();
            }
            else if (idleCount > IDLETIME3) {
                if (idleCount == IDLETIME3 + 1) wakeUpAnim();
                if (idleCount >= IDLETIME4) state &= 0xC0000000;
            } 
            state++;
            break;
            
        case (1):        //driving
            if (idleCount == 0) {
                printAngryFace();    
            }
            idleCount = 0;          
            break;
    }
}
