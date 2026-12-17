//#include "winc1500_api.h"
//#include "stdint.h"
//
//void m2mStub_SpiTxRx(uint8_t *p_txBuf,
//        uintl6_t txLen,
//        uint8_t *p_rxBuf,
//        uint16t rxLen) {
//    uintl6_t byteCount;
//    uint16_t i;
//    /* total number of byte to clock is whichever is larger, txLen or rxLen */
//    byteCount = (txLen >= rxLen) ? txLen : rxLen;
//    for (i = 0; i < byteCount; ++i) {
//        /* if still have bytes to transmit from tx buffer */
//        if (txLen > 0) {
//            SPI2BUF = *p_txBuf++;
//            --txLen;
//        }            /* else done writing bytes out from tx buffer */
//        else {
//            SPI2BUF = 0x00; /* clock out a "don't care" byte */
//        }
//        /* wait until tx/rx byte to completely clock out */
//        WaitForDataByte();
//        /* if still have bytes to read into rx buffer */
//        if (rxLen > 0) {
//            *p_rxBuf++ = SPI2BUF;
//            --rxLen;
//        }            /* else done reading bytes into rx buffer */
//        else {
//            SPI2BUF; /* read and throw away byte */
//        }
//    } /* end for loop */
//}
