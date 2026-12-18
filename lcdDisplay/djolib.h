/* Microchip Technology Inc. and its subsidiaries.  You may use this software 
 * and any derivatives exclusively with Microchip products. 
 * 
 * THIS SOFTWARE IS SUPPLIED BY MICROCHIP "AS IS".  NO WARRANTIES, WHETHER 
 * EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE, INCLUDING ANY IMPLIED 
 * WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, AND FITNESS FOR A 
 * PARTICULAR PURPOSE, OR ITS INTERACTION WITH MICROCHIP PRODUCTS, COMBINATION 
 * WITH ANY OTHER PRODUCTS, OR USE IN ANY APPLICATION. 
 *
 * IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
 * INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY KIND 
 * WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS 
 * BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE.  TO THE 
 * FULLEST EXTENT ALLOWED BY LAW, MICROCHIP'S TOTAL LIABILITY ON ALL CLAIMS 
 * IN ANY WAY RELATED TO THIS SOFTWARE WILL NOT EXCEED THE AMOUNT OF FEES, IF 
 * ANY, THAT YOU HAVE PAID DIRECTLY TO MICROCHIP FOR THIS SOFTWARE.
 *
 * MICROCHIP PROVIDES THIS SOFTWARE CONDITIONALLY UPON YOUR ACCEPTANCE OF THESE 
 * TERMS. 
 */

/* 
 * File:                ./lcd   _display/djolib.h
 * Author:              John Jeong
 * Comments:            Header file for LCD display
 * Revision history:    12/09/26  v.1
 */

// This is a guard condition so that contents of this file are not included
// more than once.  
#ifndef DJOLIB_H
#define	DJOLIB_H

#ifndef __ASSEMBLER__

#ifdef	__cplusplus
extern "C" {
#endif
    extern long state;
    
    void i2c1_init(void);
    void lcd_cmd(char cmd);
    void lcd_init(void);

    void lcd_reset(void);

    void lcd_setCursor(char x, char y);
    void lcd_CharSet(char rom);
    void lcd_printChar(char myChar);
    void lcd_printStr(const char *str);
    void lcd_clrDisplay(void);
    void lcd_setDisplay(char c);

    void delay_1ms_asm(void);
    void delay_ms_asm(unsigned int ms);
    
    void delay_1us(void);
    
    
    void printFace(void);
    void printDrowsy3(void);

#ifdef	__cplusplus
}
#endif /* __cplusplus */

#endif // __ASSEMBLER__

#endif	/* DJOLIB_H */

