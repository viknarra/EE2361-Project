
/*
 * File: Moisture_Sensor.c
 * Author: nvk20
 * Created on December 2, 2026
 */

    #define BUFSIZE 1024
    #define NUMSAMPLES 238
    #define SOILDRY 600 // soil is dry if above this
    #define SOILWET 400 // keep pump off if below this 
    #define DARK 400
    #include <p24Fxxxx.h>
    #include <xc.h>
    #include <stdlib.h>
    #include "wifi_lib.h"
    #include "lcdDisplay/djolib.h"
    #include "pwm.h"
#include "stdio.h"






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

extern long state = 0;

void setup(void) {

    CLKDIVbits.RCDIV = 0;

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

void initBuffer(void) {

    int i;

    for (i = 0; i < BUFSIZE; i++) {
        soil_buffer[i] = 0;
        light_buffer[i] = 0;
    }
}

int getAvg(volatile unsigned int *buffer) {
    unsigned long sum = 0;
    unsigned int i;
    int idx = buffer_index;

    for (i = 0; i < NUMSAMPLES; i++) {
        if (idx == 0) {
            idx = BUFSIZE;
        }
        idx--;
        sum = sum + buffer[idx];
    }
    return (int) (sum / NUMSAMPLES);
}

int main(void) {


//    SYSTEM_Initialize();
//    char water = 0;
//    int P = 0;
//    //    initBuffer();
//    //    setup();
//    //    lcd_init();
//    delay_ms_asm(1000);
//    struct ConInfo* controller = getConPtr();
//    initWifi();
    initServo();

    delay_ms_asm(100);
    //        delay_ms(100); //let buffer fill need???
    long counter = 0;
    while (1) {
        
//        int soil = getAvg(soil_buffer);
//        if (soil >= SOILDRY) {
//            water = 1;
//        } else if (soil <= SOILWET) {
//            water = 0;
//        }
//        int light = getAvg(light_buffer);
//        if (light < DARK) {
//            P = 1;
//        } else {
//            P = 0;
//        }
//        if (water && counter > 250000) {
//           
//            // turn on pump
//            LATBbits.LATB14 = 0; //turn on pump 1
//
//            delay_ms(1000); // delay for 1000ms
//            LATBbits.LATB14 = 1; // turn off pump 1
//
//            delay_ms(5000); // delay for 5000ms 
//        }
//        spinWifi();
//        getController();
        //        printFace();

        //               if (
        //                       controller->drive_forward | 
        //                       controller->drive_backward |
        //                       controller->drive_left |
        //                       controller->drive_right
        //                       ) {
        //                       printf("con: %u %u %u %u\r\n",
        //               (unsigned)controller->drive_forward,
        //               (unsigned)controller->drive_backward,
        //               (unsigned)controller->drive_left,
        //               (unsigned)controller->drive_right);
        //                   }

        setForward();
//        if (controller->drive_forward) {
//            setForward();
//        } else if (controller->drive_left) {
//            setLeft();
//        } else if (controller->drive_right) {
//            setRight();
//        } else {
//            setStop();
//        }
        
        counter += 1;
    }


    void putVal() {

        soil_buffer[buffer_index] = ADC1BUF1;
        light_buffer[buffer_index] = ADC1BUF0;
        buffer_index++;

        if(buffer_index >= BUFSIZE) {
            buffer_index = 0;
        }
    }

    void __attribute__((interrupt, auto_psv)) _ADC1Interrupt(void) {
        putVal();   
        _AD1IF = 0;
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

long int counter = 0;
    int main(void) {
        
        char water = 0;
        int P = 0;
        initBuffer();
        setup();
        initServo();
        
//        SYSTEM_Initialize();
        lcd_init();
        delay_ms_asm(1000);
//        struct ConInfo* controller = getConPtr();
//        initWifi();
        
        delay_ms_asm(100);
//        delay_ms(100); //let buffer fill need???
        while(1) {
            setForward();
            printFace();
            if (counter == 250000) {
                counter = 1;
                int soil = getAvg(soil_buffer);
                if (soil >= SOILDRY){ 
                    water = 1;
                }
                else if (soil <= SOILWET ) {
                    water = 0;
                }
                int light = getAvg(light_buffer);
                if (light < DARK){
                    P = 1;
                }
                else{
                   P = 0;
                }
                if (water) {
                    // turn on pump
                    LATBbits.LATB14 = 0; //turn on pump 1

                    delay_ms(1000); // delay for 1000ms
                    LATBbits.LATB14 = 1; // turn off pump 1
                    delay_ms(200);
                   
                }
        }
//       spinWifi();
//       getController();
       
//       if (
//               controller->drive_forward | 
//               controller->drive_backward |
//               controller->drive_left |
//               controller->drive_right
//               ) {
//               printf("con: %u %u %u %u\r\n",
//       (unsigned)controller->drive_forward,
//       (unsigned)controller->drive_backward,
//       (unsigned)controller->drive_left,
//       (unsigned)controller->drive_right);
//           }
//            
//       if (controller->drive_forward) {
//           setForward();
//       } else if (controller->drive_left) {
//           setLeft();
//       } else if (controller->drive_right) {
//           setRight();
//       } else {
//           setStop();
//       }
           
        counter++; }
        

        return 0;
    }
}
