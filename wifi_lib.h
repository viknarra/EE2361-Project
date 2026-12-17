#ifndef WIFI_LIB_H
#define	WIFI_LIB_H

#include <xc.h> // include processor files - each processor file is guarded.  
struct ConInfo{
    char drive_forward;
    char drive_backward;
    char drive_left;
    char drive_right;
};
void initWifi();
void spinWifi();
struct ConInfo* getConPtr();
void getController();


#endif	/* WIFI_LIB_H */

