#ifndef WIFI_LIB_H
#define	WIFI_LIB_H

#include <xc.h> // include processor files - each processor file is guarded.  
#define MAIN_WLAN_SSID "SSID-Example" /* < Destination SSID */
#define MAIN_WLAN_AUTH M2M_WIFI_SEC_WPA_PSK /* < Security type */
#define MAIN_WLAN_PSK "password123" /* < Password for Destination SSID */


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

