#include <p24Fxxxx.h>
#include <xc.h>
#include <stdlib.h>
#include "pwm.h"
#include "xc.h"
// Need to make sure the pins are intialized correctly with Michael
// Check the initalization of the left and right turns and ticks (understand them)
//Changing the speed on motors on the back to change directions. Need two OC's with same timer (write timer use timer 3). 
// Find what kind of motor driver I have (H-Bridge)??
void initServo(void) {
    TRISBbits.TRISB4 = 0;       // RB4 output both for motor
    TRISBbits.TRISB12 = 0;       //RB12 output for motor
    TRISAbits.TRISA3 = 0;       //RA3 output PH picks the direction (polarity) when 1 goes one direction when 0 goes other (motor 1)

    // PPS for OC1 -> RP4
    __builtin_write_OSCCONL(OSCCON & 0xbf);
    RPOR2bits.RP4R = 18;
    __builtin_write_OSCCONL(OSCCON | 0x40);
    
        // PPS for OC2 -> RP11
    __builtin_write_OSCCONL(OSCCON & 0xbf);
    RPOR6bits.RP12R = 19;
    __builtin_write_OSCCONL(OSCCON | 0x40);


    // OC1 PWM mode   Left motor
    OC1CON = 0;
    OC1R = 0;          // start stopped
    OC1RS = 0;          // How long motor stays HIGH during the period
    OC1CONbits.OCTSEL = 1;      // timer 3
    OC1CONbits.OCM = 0b110;

    //OC2 PWM mode     Right motor
    OC2CON = 0;
    OC2R = 0;          // start stopped
    OC2RS = 0;
    OC2CONbits.OCTSEL = 1;      // timer 3
    OC2CONbits.OCM = 0b110;
    
    //PH initialization
    LATAbits.LATA3 = 1; //PH direction for both  motors
    
    // Timer 3 intialization
    T3CON = 0;
    T3CONbits.TCKPS = 0b00;     // 1:1
    TMR3 = 0;
    PR3 = 799; // 20kHz freq
    T3CONbits.TON = 1;
    
}

// To turn left the left motor should have less speed than the right mode
// Speed determined by duty cycle = OC1/2RS / 800 
// Need to build UART after I ensure that motors have the correct code, work properly


void setServo_1(int Val) {
    OC1RS = Val;
}

void setServo_2(int Val) {
    OC2RS = Val;
}
void setForward(void){
    setServo_1(400);
    setServo_2(400);
}
void setLeft(void){
    setServo_1(200);  
    setServo_2(400);
}
void setRight(void){
    setServo_1(400);
    setServo_2(200);
}
void setStop(void){
    setServo_1(0);
    setServo_2(0);
}
