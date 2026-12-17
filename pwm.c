/*
 * File:   pwm.c
 * Author: nvk20
 *
 * Created on December 5, 2026, 12:57 PM
 */
#include <p24Fxxxx.h>
#include <xc.h>
#include <stdlib.h>

// PIC24FJ64GA002 Configuration Bit Settings
// CW1: FLASH CONFIGURATION WORD 1 (see PIC24 Family Reference Manual 24.1)
//#pragma config ICS = PGx1          // Comm Channel Select (Emulator EMUC1/EMUD1 pins are shared with PGC1/PGD1)
//#pragma config FWDTEN = OFF        // Watchdog Timer Enable (Watchdog Timer is disabled)
//#pragma config GWRP = OFF          // General Code Segment Write Protect (Writes to program memory are allowed)
//#pragma config GCP = OFF           // General Code Segment Code Protect (Code protection is disabled)
//#pragma config JTAGEN = OFF        // JTAG Port Enable (JTAG port is disabled)
//
//
//// CW2: FLASH CONFIGURATION WORD 2 (see PIC24 Family Reference Manual 24.1)
//#pragma config POSCMOD = NONE           // Primary Oscillator Select (Primary oscillator disabled. 
//					// Primary Oscillator refers to an external osc connected to the OSC1 and OSC2 pins)
//#pragma config I2C1SEL = PRI       // I2C1 Pin Location Select (Use default SCL1/SDA1 pins)
//#pragma config IOL1WAY = OFF       // IOLOCK Protection (IOLOCK may be changed via unlocking seq)
//#pragma config OSCIOFNC = ON       // OSC2/CLKO/RC15 functions as port I/O (RC15)
//#pragma config FCKSM = CSECME      // Clock Switching and Monitor (Clock switching is enabled, 
//                                       // Fail-Safe Clock Monitor is enabled)
//#pragma config FNOSC = FRCPLL      // Oscillator Select (Fast RC Oscillator with PLL module (FRCPLL))

#include "xc.h"
// Need to make sure the pins are intialized correctly with Michael
// Check the initalization of the left and right turns and ticks (understand them)
//Changing the speed on motors on the back to change directions. Need two OC's with same timer (write timer use timer 3). 
// Find what kind of motor driver I have (H-Bridge)??
void initServo(void) {
    CLKDIVbits.RCDIV = 0;
    TRISBbits.TRISB7 = 0;       // RB7 output
    TRISBbits.TRISB6 = 0;       //RB6 output 
    TRISBbits.TRISB4 = 0;       //RB4 output PH picks the direction (polarity) when 1 goes one direction when 0 goes other (motor 1)
    TRISBbits.TRISB5 = 0;       // RB5 output PH for motor 2 
    // PPS for OC1 -> RP7
    __builtin_write_OSCCONL(OSCCON & 0xbf);
    RPOR3bits.RP7R = 18;
    __builtin_write_OSCCONL(OSCCON | 0x40);
    
        // PPS for OC2 -> RP6
    __builtin_write_OSCCONL(OSCCON & 0xbf);
    RPOR3bits.RP6R = 19;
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
    LATBbits.LATB4 = 1; //PH one direction motor 1 
    LATBbits.LATB5 = 1; //PH one direction motor 2 
    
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

int main(void)
{
    initServo();
    setRight();
    while (1);
}