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

