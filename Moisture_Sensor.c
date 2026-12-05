
/*
 * File: Moisture_Sensor.c
 * Author: nvk20
 * Created on December 2, 2026
 */

#define BUFSIZE 1024
#define NUMSAMPLES 238
#include <p24Fxxxx.h>
#include <xc.h>
#include <stdlib.h>

// PIC24FJ64GA002 Configuration Bit Settings
// CW1: FLASH CONFIGURATION WORD 1 (see PIC24 Family Reference Manual 24.1)
#pragma config ICS = PGx1          // Comm Channel Select (Emulator EMUC1/EMUD1 pins are shared with PGC1/PGD1)
#pragma config FWDTEN = OFF        // Watchdog Timer Enable (Watchdog Timer is disabled)
#pragma config GWRP = OFF          // General Code Segment Write Protect (Writes to program memory are allowed)
#pragma config GCP = OFF           // General Code Segment Code Protect (Code protection is disabled)
#pragma config JTAGEN = OFF        // JTAG Port Enable (JTAG port is disabled)


// CW2: FLASH CONFIGURATION WORD 2 (see PIC24 Family Reference Manual 24.1)
#pragma config POSCMOD = NONE           // Primary Oscillator Select (Primary oscillator disabled. 
					// Primary Oscillator refers to an external osc connected to the OSC1 and OSC2 pins)
#pragma config I2C1SEL = PRI       // I2C1 Pin Location Select (Use default SCL1/SDA1 pins)
#pragma config IOL1WAY = OFF       // IOLOCK Protection (IOLOCK may be changed via unlocking seq)
#pragma config OSCIOFNC = ON       // OSC2/CLKO/RC15 functions as port I/O (RC15)
#pragma config FCKSM = CSECME      // Clock Switching and Monitor (Clock switching is enabled, 
                                       // Fail-Safe Clock Monitor is enabled)
#pragma config FNOSC = FRCPLL      // Oscillator Select (Fast RC Oscillator with PLL module (FRCPLL))
#include "xc.h"

volatile unsigned int soil_buffer[BUFSIZE];
volatile unsigned int light_buffer[BUFSIZE];
volatile unsigned int buffer_index = 0;


void setup(void) {

    CLKDIVbits.RCDIV = 0;

    // Configure AN0 & AN1 as analog input
    AD1PCFG = 0xFFFC;
    TRISAbits.TRISA0 = 1;
    TRISAbits.TRISA1 = 1;

    // Initialize ADC registers
    AD1CON1 = 0;
    AD1CON2 = 0;
    AD1CON3 = 0;
    AD1CHS = 0;

// Select pins
    AD1CSSL = 0x0003;

    // ADC configuration
    AD1CON1bits.FORM = 0;    // Integer output
    AD1CON1bits.SSRC = 0b111; // Auto-conversion
    AD1CON1bits.ASAM = 1;    // Auto-sampling

    AD1CON2bits.SMPI = 1;    // Interrupt after 2 conversion (can hold up to more)
    AD1CON2bits.BUFM = 0;    // One 16-word buffer

    AD1CON3bits.SAMC = 20;   // Sampling time = 20 TAD
    AD1CON3bits.ADCS = 2;    // ADC clock = 3 Tcy
    
    AD1CON2bits.CSCNA = 1;  // enables scanning for both sensors 
    AD1CON2bits.SMPI = 1; // ADC1BUF0 hold AN0, AD1CONBUF2 holds AN1

    // ADC interrupt configuration
    _AD1IP = 4;
    _AD1IF = 0;
    _AD1IE = 1;

    // Turn ADC on
    AD1CON1bits.ADON = 1;
}

void putVal(unsigned int soilvalue, unsigned int lightvalue) {

    soil_buffer[buffer_index] = soilvalue;
    light_buffer[buffer_index] = lightvalue;
    buffer_index++;
    
    if(buffer_index >= BUFSIZE) {
        buffer_index = 0;
    }
}

void __attribute__((interrupt, auto_psv)) _ADC1Interrupt(void) {

    _AD1IF = 0;

    putVal(ADC1BUF0,ADC1BUF1);
}

void initBuffer(void) {

    int i;

    for(i = 0; i < BUFSIZE; i++) {
        soil_buffer[i] = 0;
        light_buffer[i] = 0;
    }
}

int getAvg(volatile unsigned int *buffer) {
    unsigned long sum = 0;
    unsigned int i;
    int idx = buffer_index;
    
    for (i = 0; i < NUMSAMPLES; i++) {
          if (idx == 0){
            idx = BUFSIZE;
    }
          idx--; 
          sum = sum + buffer[idx];
    }
    return (int) (sum/NUMSAMPLES);        
}

int main(void) {

    initBuffer();
    setup();

    while(1) {

    }

    return 0;
}
