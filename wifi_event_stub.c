/*==============================================================================
Copyright 2016 Microchip Technology Inc.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
==============================================================================*/

#include "winc1500_api.h"
#include "wifi_stubs.h"
#include "wifi_lib.h"

//#if defined(USING_AP_SCAN)
// event flags for demo applications
static bool g_driverInitComplete;
static bool g_scanComplete;
static bool g_scanResultReady;
static bool g_connectionStateChanged;
static bool g_ipAddressAssigned;
static bool g_rssiReady;
static bool g_provisionInfoReady;
static bool g_wpsReady;
static bool g_prngReady;

void m2m_wifi_handle_events(t_m2mWifiEventType eventCode, t_wifiEventData *p_eventData) {
    switch (eventCode) {
        case M2M_WIFI_DRIVER_INIT_EVENT:
            g_driverInitComplete = true;
            break;

        case M2M_WIFI_CONN_STATE_CHANGED_EVENT:
            // event data in p_eventData->connState
            g_connectionStateChanged = true;
            break;

        case M2M_WIFI_SYS_TIME_EVENT:
            // event data in p_eventData->sysTime
            dprintf("   EVENT: M2M_WIFI_SYS_TIME_EVENT\n");
            break;

        case M2M_WIFI_CONN_INFO_RESPONSE_EVENT:
            // event data in p_eventData->connInfo
            dprintf("   EVENT: M2M_WIFI_CONN_INFO_RESPONSE_EVENT\n");
            break;

        case M2M_WIFI_IP_ADDRESS_ASSIGNED_EVENT:
            // Occurs in STA mode when an IP address is assigned to the host MCU
            // Occurs in SoftAP mode when a client joins the AP network

            // event data in p_eventData->ipConfig
            dprintf("   EVENT: M2M_WIFI_IP_ADDRESS_ASSIGNED_EVENT\n");
            //            p_eventData->ipConfig.u32DhcpLeaseTime = FIX_ENDIAN_32(g_eventData.ipConfig.u32DhcpLeaseTime);
            //            uint32_t ip = g_eventData.ipConfig.u32StaticIp;
            //            printf("IP assigned: %u.%u.%u.%u\r\n",
            //                    (unsigned) ((ip >> 24) & 0xFF),
            //                    (unsigned) ((ip >> 16) & 0xFF),
            //                    (unsigned) ((ip >> 8) & 0xFF),
            //                    (unsigned) (ip & 0xFF));
            g_ipAddressAssigned = true;
            wifi_record_ip_address(p_eventData->ipConfig.u32StaticIp);
            break;

        case M2M_WIFI_WPS_EVENT:
            // event data in p_eventData->wpsInfo
            dprintf("   EVENT: M2M_WIFI_WPS_EVENT\n");
            g_wpsReady = true;
            break;

        case M2M_WIFI_IP_CONFLICT_EVENT:
            // event data in p_eventData->conflictedIpAddress
            dprintf("   EVENT: M2M_WIFI_IP_CONFLICT_EVENT\n");
            break;

        case M2M_WIFI_SCAN_DONE_EVENT:
            // event data in p_eventData->scanDone
            dprintf("   EVENT: M2M_WIFI_SCAN_DONE_EVENT\n");
            uint8_t num_aps = p_eventData->scanDone.u8NumofCh;
            uint8_t idx;

            printf("Scan complete: %u network(s) found\r\n", (unsigned) num_aps);
            for (idx = 0; idx < num_aps; ++idx) {
                m2m_wifi_req_scan_result(idx);
            }
            g_scanComplete = true;
            break;

        case M2M_WIFI_SCAN_RESULT_EVENT:
            // event data in p_eventData->scanResult
            dprintf("   EVENT: M2M_WIFI_SCAN_RESULT_EVENT\n");
            const tstrM2mWifiscanResult *res = &p_eventData->scanResult;
            char ssid_buf[M2M_MAX_SSID_LEN + 1];
            uint16_t copy_len = (M2M_MAX_SSID_LEN < sizeof (ssid_buf) - 1)
                    ? M2M_MAX_SSID_LEN
                    : (sizeof (ssid_buf) - 1);

            memcpy(ssid_buf, res->au8SSID, copy_len);
            ssid_buf[copy_len] = '\0';

            printf("[%u] SSID: %s | CH: %u | RSSI: %d dBm | Auth: %u | BSSID: %02X:%02X:%02X:%02X:%02X:%02X\r\n",
                    (unsigned) res->u8Index,
                    ssid_buf,
                    (unsigned) res->u8ch,
                    (int) res->s8Rssi,
                    (unsigned) res->u8AuthType,
                    res->au8BSSID[0], res->au8BSSID[1], res->au8BSSID[2],
                    res->au8BSSID[3], res->au8BSSID[4], res->au8BSSID[5]);
            g_scanResultReady = true;
            break;

        case M2M_WIFI_RSSI_EVENT:
            // event data in p_eventData->rssi
            g_rssiReady = true;
            break;

        case M2M_WIFI_PROVISION_INFO_EVENT:
            // event data in p_eventData->provisionInfo
            dprintf("   EVENT: M2M_WIFI_PROVISION_INFO_EVENT\n");
            g_provisionInfoReady = true;
            break;

        case M2M_WIFI_DEFAULT_CONNNECT_EVENT:
            // event data in p_eventData->defaultConnInfo
            dprintf("   EVENT: M2M_WIFI_DEFAULT_CONNNECT_EVENT\n");
            break;

        case M2M_WIFI_PRNG_EVENT:
            dprintf("   EVENT: M2M_WIFI_PRNG_EVENT\n");
            // event data in p_eventData->prng
            g_prngReady = true;
            break;

        default:
            dprintf("!!!! Unknown Wi-Fi event (%d)\r\n", eventCode);
            break;
    }
}

void m2m_error_handle_events(uint32_t errorCode) // See t_m2mWifiErrorCodes
{
    dprintf("   \nERROR EVENT: %lu\n", errorCode);
}

void ClearWiFiEventStates(void) {
    g_driverInitComplete = false;
    g_scanComplete = false;
    g_scanResultReady = false;
    g_connectionStateChanged = false;
    g_ipAddressAssigned = false;
    g_rssiReady = false;
    g_provisionInfoReady = false;
    g_wpsReady = false;
    g_prngReady = false;
}

bool isDriverInitComplete(void) {
    bool res = g_driverInitComplete;
    g_driverInitComplete = false;
    return res;
}

bool isScanComplete(void) {
    bool res = g_scanComplete;
    g_scanComplete = false;
    return res;
}

bool isScanResultReady(void) {
    bool res = g_scanResultReady;
    g_scanResultReady = false;
    return res;
}

bool isConnectionStateChanged(void) {
    bool res = g_connectionStateChanged;
    g_connectionStateChanged = false;
    return res;
}

bool isIpAddressAssigned(void) {
    bool res = g_ipAddressAssigned;
    g_ipAddressAssigned = false;
    return res;
}

bool isRssiReady(void) {
    bool res = g_rssiReady;
    g_rssiReady = false;
    return res;
}

bool isProvisionInfoReady(void) {
    bool res = g_provisionInfoReady;
    g_provisionInfoReady = false;
    return res;
}

bool isWpsReady(void) {
    bool res = g_wpsReady;
    g_wpsReady = false;
    return res;
}

bool isPrngReady(void) {
    bool res = g_prngReady;
    g_prngReady = false;
    return res;
}

