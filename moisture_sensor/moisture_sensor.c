#define BUFSIZE 1024
#define NUMSAMPLES 238
#include <p24Fxxxx.h>
#include <xc.h>
#include "moisture_sensor.h"


volatile unsigned int soil_buffer[BUFSIZE];
volatile unsigned int light_buffer[BUFSIZE];
volatile unsigned int buffer_index = 0;

extern long state = 0;

void initBuffer(void) {

    int i;

    for (i = 0; i < BUFSIZE; i++) {
        soil_buffer[i] = 0;
        light_buffer[i] = 0;
    }
}

void MoistureSetup(void) {
    initBuffer();

    // Configure AN9 & AN1 as analog input
    AD1PCFG = 0xFFFF;
    AD1PCFGbits.PCFG1 = 0; // AN1
    AD1PCFGbits.PCFG9 = 0; // AN9

    TRISBbits.TRISB15 = 1; // moisture
    TRISAbits.TRISA1 = 1; //light
    TRISBbits.TRISB14 = 0; //relay --> pump (IN1)
    LATBbits.LATB14 = 1; // 0 = Pump on, pump off = 1 pump 1 

    ODCBbits.ODB14 = 1; // Open Drain, difference: making LATB to 1 makes the pin floating


    // Initialize ADC registers
    AD1CON1 = 0;
    AD1CON2 = 0;
    AD1CON3 = 0;
    AD1CHS = 0;

    // Select pins
    AD1CSSL = 0b1000000010;

    // ADC configuration
    AD1CON1bits.FORM = 0; // Integer output
    AD1CON1bits.SSRC = 0b111; // Auto-conversion
    AD1CON1bits.ASAM = 1; // Auto-sampling

    AD1CON2bits.SMPI = 1; // Interrupt after 2 conversion (can hold up to more)
    AD1CON2bits.BUFM = 0; // One 16-word buffer

    AD1CON3bits.SAMC = 31; // Sampling time = 20 TAD
    AD1CON3bits.ADCS = 63; // ADC clock = 3 Tcy

    AD1CON2bits.CSCNA = 1; // enables scanning for both sensors 
    AD1CON2bits.SMPI = 1; // ADC1BUF0 hold AN0, AD1CONBUF2 holds AN1

    // ADC interrupt configuration
    _AD1IP = 4;
    _AD1IF = 0;
    _AD1IE = 1;

    // Turn ADC on
    AD1CON1bits.ADON = 1;
}

void delay_ms(int time) {
    T2CON = 0;
    T2CONbits.TCKPS = 0b00; // 1:1
    TMR2 = 0;
    PR2 = 15999; // 1ms 
    _T2IF = 0;
    T2CONbits.TON = 1;
    while (time--) { // count down until timer reaches zero
        while (!_T2IF); // every time 1 ms (1 period) is trigger _T1IF becomes 1. Count by 1 ms until time counts to 0
        _T2IF = 0;
    }
}

void putVal() {

    soil_buffer[buffer_index] = ADC1BUF1;
    light_buffer[buffer_index] = ADC1BUF0;
    buffer_index++;

    if (buffer_index >= BUFSIZE) {
        buffer_index = 0;
    }
}

void __attribute__((interrupt, auto_psv)) _ADC1Interrupt(void) {
    putVal();
    _AD1IF = 0;
}



int getAvg() {
    unsigned long sum = 0;
    unsigned int i;
    int idx = buffer_index;

    for (i = 0; i < NUMSAMPLES; i++) {
        if (idx == 0) {
            idx = BUFSIZE;
        }
        idx--;
        sum = sum + soil_buffer[idx];
    }
    return (int) (sum / NUMSAMPLES);
}