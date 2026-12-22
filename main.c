#include <p24Fxxxx.h>
#include <xc.h>
#include <stdlib.h>
#include "djolib.h"
#include "pwm.h"
#include "stdio.h"
#include "moisture_sensor.h"
#include "xc.h"
#include "wifi_lib.h"




#define SOILDRY 600 // soil is dry if above this
#define SOILWET 400 // keep pump off if below this 
#define DARK 400

int main(void) {
    SYSTEM_Initialize();
    char water = 0;
    int P = 0;
    MoistureSetup();
    lcd_init();
    initWifi();
    struct ConInfo* controller = getConPtr();
    initServo();


    while (1) {
        printFace();

        int soil = getAvg();
        if (soil >= SOILDRY) {
            water = 1;
        } else if (soil <= SOILWET) {
            water = 0;
        }
        int light = getAvg();
        if (light < DARK) {
            P = 1;
        } else {
            P = 0;
        }
        if (water) {
            // turn on pump
            LATBbits.LATB14 = 0; //turn on pump 1

            delay_ms(1000); // delay for 1000ms
            LATBbits.LATB14 = 1; // turn off pump 1
            delay_ms(200);

        }

        spinWifi();
        getController();

        if (controller->drive_forward) {
            setForward();
        } else if (controller->drive_left) {
            setLeft();
        } else if (controller->drive_right) {
            setRight();
        } else {
            setStop();
        }
    }


    return 0;

}