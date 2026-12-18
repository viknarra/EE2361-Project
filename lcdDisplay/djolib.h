#include <xc.h>
#include <p24FJ64GA002.h>

#include "djolib.h"

const int CONTRAST = 0b110000;


// Delay from Assembly code
void delay_ms_asm(unsigned int ms) {
    while (ms--) {
        delay_1ms_asm();
    }
}

// Initialization functions
void i2c1_init(void) {
    AD1PCFG |= 0x0030;
    I2C2CONbits.I2CEN = 0;       
    I2C2BRG = 157;           // Baud rate generator reload value
    
    _MI2C2IF = 0;  
    I2C2CONbits.DISSLW = 1;  // Slew rate control OFF (for 100 kHz mode)
    I2C2CONbits.I2CEN  = 1;  // Enable the I2C1 module and take over SDA1/SCL1 pins
}


void lcd_cmd(char cmd) {
    I2C2CONbits.SEN = 1;        //start
    while (I2C2CONbits.SEN);
    
    _MI2C2IF = 0; 
    I2C2TRN = 0x78;             //address
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0; 
    I2C2TRN = 0x00;             //control
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0; 
    I2C2TRN = cmd;              //data
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    I2C2CONbits.PEN = 1;        //stop
    while (I2C2CONbits.PEN);
}

void lcd_reset(void) {
//    TRISBbits.TRISB6 = 0;      // output (pin must also be digital, see AD1PCFG)
//    LATBbits.LATB6  = 1;
    TRISAbits.TRISA0 = 0;
    LATAbits.LATA0 = 1;
    delay_ms_asm(50);              // power-up wait
//    LATBbits.LATB6  = 0;
    LATAbits.LATA0 = 0;
    delay_ms_asm(10);              // hold reset low
//    LATBbits.LATB6  = 1;
    LATAbits.LATA0 = 1;
    delay_ms_asm(2);               // wait after reset release
}

void lcd_CharSet(char rom) {    //0 = ROM A,   4 = ROM B,  8 = ROM C
    lcd_cmd(0x3A);              //Function set RE=1
    
    I2C2CONbits.SEN = 1;        // Start
    while(I2C2CONbits.SEN);
    
    //Enable ROM character set selection
    _MI2C2IF = 0;
    I2C2TRN = 0x78;             // Address
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0;
    I2C2TRN = 0x00;             // Control
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0;
    I2C2TRN = 0x72;             // Data
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    I2C2CONbits.PEN = 1;        // Stop
    while (I2C2CONbits.PEN);
    
    //Select ROM character set
    I2C2CONbits.SEN = 1;        // Start
    while(I2C2CONbits.SEN);
    
    _MI2C2IF = 0;
    I2C2TRN = 0x78;             // Address
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0;
    I2C2TRN = 0x40;             // Control
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0;
    I2C2TRN = (0x00 | rom);     // Data
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    I2C2CONbits.PEN = 1;        // Stop
    while (I2C2CONbits.PEN);
    
    lcd_cmd(0x38);              //Function set RE=0 
}

void lcd_setDisplay(char cmd) {
    lcd_cmd(0x3A);
    
    lcd_cmd(cmd);
        
    lcd_cmd(0x3C);
}

void lcd_init(void) {
    i2c1_init();
    lcd_reset();
    
    lcd_cmd(0x3A);                  //Function Set RE=1  REV=0
    lcd_cmd(0x09);                  //Enable 3 / 4 line display 
    lcd_cmd(0x06);                  //bottom view
    lcd_cmd(0x1E);                  //BS1=1         for bias 1/6 (BS1:BS0 = '11')
    
    lcd_cmd(0x39);                  //Function Set RE=0 IS=1
    lcd_cmd(0x1B);                  //BS0=1         for bias 1/6 (BS1:BS0 = '11')
    lcd_cmd(0x6E);                  //Divider on and set value
    lcd_cmd(0x54 | CONTRAST>>4);    //Booster on and set contrast (DB1=C5, DB0=C4)
    lcd_cmd(0x70 | CONTRAST);       //Set contrast (DB3-DB0=C3-C0)
    
    lcd_cmd(0x38);                  //Function Set RE=0 IS=0
    lcd_cmd(0x0C);                  //Display on, cursor on, blink off
    lcd_CharSet(0);                 //Select ROM A character set       
    
    lcd_cmd(0x01);                  //clear display 
    lcd_setDisplay(0x38);           //set display
}


// Running display functions
void lcd_clrDisplay(void) {
    lcd_cmd(0x01);                  //clear display 
}

void lcd_setCursor(char x, char y) {
    lcd_cmd((0x80 | (0x20 * y + x)));
}

void lcd_printChar(char myChar) {
    I2C2CONbits.SEN = 1;        //start 
    while (I2C2CONbits.SEN);
    
    _MI2C2IF = 0; 
    I2C2TRN = 0x78;             //address
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0; 
    I2C2TRN = 0x40;             //control
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    _MI2C2IF = 0; 
    I2C2TRN = myChar;           //data
    while (!_MI2C2IF || I2C2STATbits.TRSTAT);
    
    I2C2CONbits.PEN = 1;        //stop
    while (I2C2CONbits.PEN);
}

void lcd_printStr(const char *str) {
    while (*str) {
        lcd_printChar(*str);
        str++;
    }
}   