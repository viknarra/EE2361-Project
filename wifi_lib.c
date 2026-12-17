#include "wifi_lib.h"
//#include "winc1500/winc1500_api.h"
#include "winc1500_api.h"
//#include "wifi_stubs.h"
#include "wf_socket.h"
#include "wifi_stubs.h"


//#define MAIN_WLAN_SSID "UofM-IoT" /* < Destination SSID */
//#define MAIN_WLAN_AUTH M2M_WIFI_SEC_WPA_PSK /* < Security type */
//#define MAIN_WLAN_PSK "magnets9undemure" /* < Password for Destination SSID */

#define MAIN_WLAN_SSID "FBB" /* < Destination SSID */
#define MAIN_WLAN_AUTH M2M_WIFI_SEC_WPA_PSK /* < Security type */
#define MAIN_WLAN_PSK "plunder11" /* < Password for Destination SSID */

#define UDP_PORT 5005

#define UDP_RX_MAX_LEN 256

static uint8_t s_driver_rx_buf[UDP_RX_MAX_LEN];
static uint8_t s_latest_msg[UDP_RX_MAX_LEN + 1];

static struct ConInfo local_con_info;
static volatile bool s_new_msg_available = false;
static SOCKET s_rx_sock = -1;

static bool g_bindOccurred;
static bool g_listenOccurred;
static bool g_acceptOccurred;
static bool g_connectOccurred;
static bool g_dnsResolved;
static bool g_recv;
static bool g_recvFrom;
static bool g_sendTo;
static bool g_send;
static bool g_pingReply;

static volatile uint32_t s_current_ip = 0;
static volatile bool s_has_ip = false;

static tpfAppSocketCb gpfAppSocketCb = NULL;
static tpfAppResolveCb gpfAppResolveCb = NULL;


void spinWifi() {
    m2m_wifi_task();
}

void print_winc_mac_address(void) {
    uint8_t mac_addr[M2M_MAC_ADDRESS_LEN] = {0};

    m2m_wifi_get_mac_address(mac_addr);
    printf("WINC1500 MAC: %02X:%02X:%02X:%02X:%02X:%02X\r\n",
            mac_addr[0], mac_addr[1], mac_addr[2],
            mac_addr[3], mac_addr[4], mac_addr[5]);
}

void wifi_record_ip_address(uint32_t ip_addr)
{
    s_current_ip = ip_addr;
    s_has_ip = (ip_addr != 0U);
}

void print_current_ip_address(void)
{
    uint32_t ip;
    bool valid;

    IEC1bits.INT1IE = 0;
    ip = s_current_ip;
    valid = s_has_ip;
    IEC1bits.INT1IE = 1;

    if (!valid || ip == 0U) {
        printf("IP Address: <not assigned>\r\n");
        return;
    }

printf("IP (net order): %u.%u.%u.%u (raw 0x%08lX)\r\n",
           (unsigned)((ip >> 0)  & 0xFFU),
           (unsigned)((ip >> 8)  & 0xFFU),
           (unsigned)((ip >> 16) & 0xFFU),
           (unsigned)((ip >> 24) & 0xFFU),
           (unsigned long)ip);
}

void initWifi() {
    printf("\nsystem init complete\n");
    m2m_wifi_init();

    while (!isDriverInitComplete()) {
        m2m_wifi_task();
    }
    printf("finished sipning for init\n");
    //
    print_winc_mac_address();
    printf("got mac address\n");

    m2m_wifi_connect((char *)MAIN_WLAN_SSID, (uint8_t)strlen(MAIN_WLAN_SSID), MAIN_WLAN_AUTH, (void *)MAIN_WLAN_PSK, M2M_WIFI_CH_ALL);
    while (!isIpAddressAssigned()) {
        m2m_wifi_task();
    }
    print_current_ip_address();
    
    udp_init_and_bind(UDP_PORT);
    while (!g_bindOccurred) {
        m2m_wifi_task();
    }
    
//    if (udp_send_to_laptop(10, 131, 73, 83, LAPTOP_UDP_PORT, "Hello World")) {
//        printf("sent\n");
//    } else {
//        printf("failed to send\n");
//    }
    
}

const char *msg = "Hello from PIC24FJ64GA002\r\n";

/* Helper for IPv4 octets in host order, e.g., 192, 168, 1, 50 -> network order uint32_t */
static uint32_t make_ipv4_net_order(uint8_t a, uint8_t b, uint8_t c, uint8_t d)
{
    uint32_t host_ip = ((uint32_t)a << 24) |
                       ((uint32_t)b << 16) |
                       ((uint32_t)c << 8)  |
                       (uint32_t)d;
    return _htonl(host_ip);
}


static SOCKET g_udp_sock = -1;
static volatile bool g_udp_bound = false;
static volatile bool g_udp_sent = false;
static volatile int8_t g_bind_err = 0;
static volatile int16_t g_send_result = 0;

void ClearSocketEventStates(void)
{
    g_udp_bound = false;
    g_udp_sent = false;
    g_bind_err = 0;
    g_send_result = 0;
}

bool udp_init_and_bind(uint16_t local_port)
{
    struct sockaddr_in local_addr;
    int8_t rc;

    ClearSocketEventStates();
    g_udp_sock = socket(AF_INET, SOCK_DGRAM, 0);
    if (g_udp_sock < 0) {
        printf("socket() failed: %d\r\n", (int)g_udp_sock);
        return false;
    }

    memset(&local_addr, 0, sizeof(local_addr));
    local_addr.sin_family = AF_INET;
    local_addr.sin_port = _htons(local_port);
    local_addr.sin_addr.s_addr = 0; /* Accept/bind local interface IP */

    rc = bind(g_udp_sock, (struct sockaddr *)&local_addr, sizeof(local_addr));
    if (rc != SOCK_ERR_NO_ERROR) {
        printf("bind() failed: %d\r\n", (int)rc);
        close(g_udp_sock);
        g_udp_sock = -1;
        return false;
    }

    return true;
}

bool udp_send_to_laptop(uint8_t a, uint8_t b, uint8_t c, uint8_t d, uint16_t port, const char *text)
{
    struct sockaddr_in dest_addr;
    uint16_t len = (uint16_t)strlen(text);
    int8_t rc;

    if (g_udp_sock < 0 || !g_udp_bound) {
        return false;
    }
    if (len > SOCKET_BUFFER_MAX_LENGTH) {
        len = SOCKET_BUFFER_MAX_LENGTH;
    }

    memset(&dest_addr, 0, sizeof(dest_addr));
    dest_addr.sin_family = AF_INET;
    dest_addr.sin_port = _htons(port);
    dest_addr.sin_addr.s_addr = make_ipv4_net_order(a, b, c, d);

    g_udp_sent = false;
    rc = sendto(g_udp_sock, (void *)text, len, 0, (struct sockaddr *)&dest_addr, sizeof(dest_addr));
    if (rc != SOCK_ERR_NO_ERROR) {
        printf("sendto() failed: %d\r\n", (int)rc);
        return false;
    }

    return true;
}

struct ConInfo* getConPtr(){
    return &local_con_info;
}

//void getController() {
//    if (!s_new_msg_available) {
//        return;
//    }
//    s_new_msg_available = false;
//    
//    /* Briefly disable INT1 while copying shared state written by event/driver flow */
//    IEC1bits.INT1IE = 0;
//    
//    printf("con: %d\n", s_driver_rx_buf[0]);
//    local_con_info.drive_forward = s_driver_rx_buf[0];
//    local_con_info.drive_backward = s_driver_rx_buf[1];
//    local_con_info.drive_left = s_driver_rx_buf[2];
//    local_con_info.drive_right = s_driver_rx_buf[3];
//    
//    IEC1bits.INT1IE = 1;
//}

//void getController(void)
//{
//    uint8_t b0 = 0, b1 = 0, b2 = 0, b3 = 0;
//
//    IEC1bits.INT1IE = 0;
//    if (s_new_msg_available) {
//        s_new_msg_available = false;
//        b0 = s_latest_msg[0];
//        b1 = s_latest_msg[1];
//        b2 = s_latest_msg[2];
//        b3 = s_latest_msg[3];
//    }
//    IEC1bits.INT1IE = 1;
//
//
//
////    printf("con: %u %u %u %u\r\n", local_con_info.drive_forward, local_con_info.drive_backward, local_con_info.drive_left, local_con_info.drive_right);
//}

void getController(void)
{
    uint8_t b0 = 0, b1 = 0, b2 = 0, b3 = 0;
    bool has_msg = false;

    IEC1bits.INT1IE = 0;
    if (s_new_msg_available) {
        s_new_msg_available = false;
        has_msg = true;
        b0 = s_latest_msg[0];
        b1 = s_latest_msg[1];
        b2 = s_latest_msg[2];
        b3 = s_latest_msg[3];
    }
    IEC1bits.INT1IE = 1;

    if (!has_msg) {
        return;
    }

    local_con_info.drive_forward  = (b0 != 0U);
    local_con_info.drive_backward = (b1 != 0U);
    local_con_info.drive_left     = (b2 != 0U);
    local_con_info.drive_right    = (b3 != 0U);

    printf("con: %u %u %u %u\r\n",
           (unsigned)local_con_info.drive_forward,
           (unsigned)local_con_info.drive_backward,
           (unsigned)local_con_info.drive_left,
           (unsigned)local_con_info.drive_right);
}

static void arm_udp_recv(SOCKET sock)
{
    if (sock >= 0) {
        int8_t err = recvfrom(sock, s_driver_rx_buf, sizeof(s_driver_rx_buf), 0);
        printf("got recvfrom error: %d\n", err);
    } else {
        printf("invalid sock\n");
    }
}

//void m2m_socket_handle_events(SOCKET sock, t_m2mSocketEventType eventCode, t_socketEventData *p_eventData) {
//    printf("sock_cb: sock=%d event=%d\r\n", (int)sock, (int)eventCode);
//    switch (eventCode) {
//        case M2M_SOCKET_BIND_EVENT:
//            // event data in p_eventData->bindStatus
//            g_bindOccurred = true;
//            g_bind_err = p_eventData->bindStatus;
//            g_udp_bound = (g_bind_err == SOCK_ERR_NO_ERROR);
//            if (g_udp_bound) { 
//                s_rx_sock = sock;
//                arm_udp_recv(s_rx_sock);
//            }
//            printf("UDP bind event (sock=%d): status=%d\r\n", (int)sock, (int)g_bind_err);
//            break;
//
//        case M2M_SOCKET_LISTEN_EVENT:
//            // event data in p_eventData->listenStatus
//            g_listenOccurred = true;
//            break;
//
//        case M2M_SOCKET_ACCEPT_EVENT:
//            // event data in p_eventData->acceptResponse
//            g_acceptOccurred = true;
//            break;
//
//        case M2M_SOCKET_CONNECT_EVENT:
//            // event data in p_eventData->connectResponse;
//            g_connectOccurred = true;
//            break;
//
//        case M2M_SOCKET_DNS_RESOLVE_EVENT:
//            // sock parameter not valid for this event
//            // event data in p_eventData->dnsReply
//            g_dnsResolved = true;
//            if (gpfAppResolveCb)
//                gpfAppResolveCb(m2m_wifi_get_socket_event_data()->dnsReply.hostName, m2m_wifi_get_socket_event_data()->dnsReply.hostIp);
//            break;
//
//        case M2M_SOCKET_RECV_EVENT:
//            printf("socket recv event\n");
//            if (p_eventData->recvMsg.bufSize > 0 && p_eventData->recvMsg.p_rxBuf != NULL) {
//                uint16_t n = (uint16_t)p_eventData->recvMsg.bufSize;
//                if (n > UDP_RX_MAX_LEN) {
//                    n = UDP_RX_MAX_LEN;
//                }
//                memcpy(s_driver_rx_buf, p_eventData->recvMsg.p_rxBuf, n);
//                s_new_msg_available = true;
//            }
//            /* Re-arm recvfrom() for subsequent datagrams */
//            arm_udp_recv(sock);
//            g_recv = true;
//            printf("received packet\n");
//            break;
//
//        case M2M_SOCKET_RECVFROM_EVENT:
//            // event data is in p_eventData->recvMsg
//            g_recvFrom = true;
//            break;
//
//        case M2M_SOCKET_SEND_EVENT:
//            // event data is in p_eventData->numSendBytes;
//            g_send = true;
//            break;
//
//        case M2M_SOCKET_SENDTO_EVENT:
//            // event data is in p_eventData->numSendBytes;
//            g_sendTo = true;
//            break;
//
//        case M2M_SOCKET_PING_RESPONSE_EVENT:
//            // sock parameter not valid for this event
//            // event data is in p_eventData->pingReply
//            g_pingReply = true;
//            break;
//    }
//
//    if (gpfAppSocketCb)
//        gpfAppSocketCb(sock, eventCode, p_eventData);
//}

void m2m_socket_handle_events(SOCKET sock, t_m2mSocketEventType eventCode, t_socketEventData *p_eventData) {
    printf("sock_cb: sock=%d event=%d\r\n", (int)sock, (int)eventCode);
    switch (eventCode) {
        case M2M_SOCKET_BIND_EVENT:
            g_bindOccurred = true;
            if (p_eventData != NULL) {
                g_bind_err = p_eventData->bindStatus;
                g_udp_bound = (g_bind_err == SOCK_ERR_NO_ERROR);
                printf("UDP bind event (sock=%d): status=%d\r\n", (int)sock, (int)g_bind_err);
                if (g_udp_bound) {
                    s_rx_sock = sock;
                    arm_udp_recv(s_rx_sock);
                }
            }
            break;

        case M2M_SOCKET_LISTEN_EVENT:
            g_listenOccurred = true;
            break;

        case M2M_SOCKET_ACCEPT_EVENT:
            g_acceptOccurred = true;
            break;

        case M2M_SOCKET_CONNECT_EVENT:
            g_connectOccurred = true;
            break;

        case M2M_SOCKET_DNS_RESOLVE_EVENT:
            g_dnsResolved = true;
            if (gpfAppResolveCb)
                gpfAppResolveCb(m2m_wifi_get_socket_event_data()->dnsReply.hostName, m2m_wifi_get_socket_event_data()->dnsReply.hostIp);
            break;

        case M2M_SOCKET_RECV_EVENT:
            g_recv = true;
            break;

        case M2M_SOCKET_RECVFROM_EVENT:
            g_recvFrom = true;
            if (p_eventData != NULL &&
                p_eventData->recvMsg.bufSize > 0 &&
                p_eventData->recvMsg.p_rxBuf != NULL) {
                uint16_t n = (uint16_t)p_eventData->recvMsg.bufSize;
                if (n > UDP_RX_MAX_LEN) {
                    n = UDP_RX_MAX_LEN;
                }
                memcpy(s_latest_msg, p_eventData->recvMsg.p_rxBuf, n);
                s_latest_msg[n] = '\0';
                s_new_msg_available = true;
                printf("received packet (%u bytes)\r\n", (unsigned)n);
            }
            /* Re-arm recvfrom() for subsequent datagrams */
            arm_udp_recv(sock);
            break;

        case M2M_SOCKET_SEND_EVENT:
            g_send = true;
            break;

        case M2M_SOCKET_SENDTO_EVENT:
            g_sendTo = true;
            break;

        case M2M_SOCKET_PING_RESPONSE_EVENT:
            g_pingReply = true;
            break;
    }

    if (gpfAppSocketCb)
        gpfAppSocketCb(sock, eventCode, p_eventData);
}