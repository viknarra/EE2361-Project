#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=mkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=mcc_generated_files/clock.c mcc_generated_files/ext_int.c mcc_generated_files/interrupt_manager.c mcc_generated_files/mcc.c mcc_generated_files/pin_manager.c mcc_generated_files/spi1.c mcc_generated_files/system.c mcc_generated_files/tmr1.c mcc_generated_files/traps.c mcc_generated_files/uart2.c mcc_generated_files/where_was_i.s Moisture_Sensor.c ota_event_stub.c stubs.c wf_mcu_driver_stub.c wifi_event_stub.c wifi_lib.c winc1500/src/wf_asic.c winc1500/src/wf_hif.c winc1500/src/wf_ota.c winc1500/src/wf_socket.c winc1500/src/wf_spi.c winc1500/src/wf_spi_flash.c winc1500/src/wf_utils.c winc1500/src/wf_wifi.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/spi1.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/tmr1.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/Moisture_Sensor.o ${OBJECTDIR}/ota_event_stub.o ${OBJECTDIR}/stubs.o ${OBJECTDIR}/wf_mcu_driver_stub.o ${OBJECTDIR}/wifi_event_stub.o ${OBJECTDIR}/wifi_lib.o ${OBJECTDIR}/winc1500/src/wf_asic.o ${OBJECTDIR}/winc1500/src/wf_hif.o ${OBJECTDIR}/winc1500/src/wf_ota.o ${OBJECTDIR}/winc1500/src/wf_socket.o ${OBJECTDIR}/winc1500/src/wf_spi.o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o ${OBJECTDIR}/winc1500/src/wf_utils.o ${OBJECTDIR}/winc1500/src/wf_wifi.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o
POSSIBLE_DEPFILES=${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/ext_int.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/spi1.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/tmr1.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/Moisture_Sensor.o.d ${OBJECTDIR}/ota_event_stub.o.d ${OBJECTDIR}/stubs.o.d ${OBJECTDIR}/wf_mcu_driver_stub.o.d ${OBJECTDIR}/wifi_event_stub.o.d ${OBJECTDIR}/wifi_lib.o.d ${OBJECTDIR}/winc1500/src/wf_asic.o.d ${OBJECTDIR}/winc1500/src/wf_hif.o.d ${OBJECTDIR}/winc1500/src/wf_ota.o.d ${OBJECTDIR}/winc1500/src/wf_socket.o.d ${OBJECTDIR}/winc1500/src/wf_spi.o.d ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d ${OBJECTDIR}/winc1500/src/wf_utils.o.d ${OBJECTDIR}/winc1500/src/wf_wifi.o.d ${OBJECTDIR}/lcdDisplay/djolibASM.o.d ${OBJECTDIR}/lcdDisplay/djolibC.o.d ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/spi1.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/tmr1.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/Moisture_Sensor.o ${OBJECTDIR}/ota_event_stub.o ${OBJECTDIR}/stubs.o ${OBJECTDIR}/wf_mcu_driver_stub.o ${OBJECTDIR}/wifi_event_stub.o ${OBJECTDIR}/wifi_lib.o ${OBJECTDIR}/winc1500/src/wf_asic.o ${OBJECTDIR}/winc1500/src/wf_hif.o ${OBJECTDIR}/winc1500/src/wf_ota.o ${OBJECTDIR}/winc1500/src/wf_socket.o ${OBJECTDIR}/winc1500/src/wf_spi.o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o ${OBJECTDIR}/winc1500/src/wf_utils.o ${OBJECTDIR}/winc1500/src/wf_wifi.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o

# Source Files
SOURCEFILES=mcc_generated_files/clock.c mcc_generated_files/ext_int.c mcc_generated_files/interrupt_manager.c mcc_generated_files/mcc.c mcc_generated_files/pin_manager.c mcc_generated_files/spi1.c mcc_generated_files/system.c mcc_generated_files/tmr1.c mcc_generated_files/traps.c mcc_generated_files/uart2.c mcc_generated_files/where_was_i.s Moisture_Sensor.c ota_event_stub.c stubs.c wf_mcu_driver_stub.c wifi_event_stub.c wifi_lib.c winc1500/src/wf_asic.c winc1500/src/wf_hif.c winc1500/src/wf_ota.c winc1500/src/wf_socket.c winc1500/src/wf_spi.c winc1500/src/wf_spi_flash.c winc1500/src/wf_utils.c winc1500/src/wf_wifi.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=24FJ64GA002
MP_LINKER_FILE_OPTION=,--script=p24FJ64GA002.gld
# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/3a9e8a1328368418e2d9754a377a2a36bb9b6694 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/6e6c90de4b2ee2c97fb428fd5bde3232cf1b0d6f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/e62216f2e5e1b33ceab4d87ab915c2303a9bd71a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/4fbc16408c26e6911085ad48cfede4ba5ff0c651 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/a4191eb23d8ca1781b3616f9c218c389de011552 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/spi1.o: mcc_generated_files/spi1.c  .generated_files/flags/default/5e2e73293cbc00c18292cdbbc560d3ab1ce3ea03 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/spi1.c  -o ${OBJECTDIR}/mcc_generated_files/spi1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/spi1.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/99213b5f9b118771e8426abfb5a0f8a7a9e91163 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr1.o: mcc_generated_files/tmr1.c  .generated_files/flags/default/1fb3ed074eb419d10757f662bfeb6180eb213aad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr1.c  -o ${OBJECTDIR}/mcc_generated_files/tmr1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr1.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/bda13c5f5492e7d31d55c962a3103635d3a156ef .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/9b9688dfd0834036794904dd50282cf001b9b0b5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Moisture_Sensor.o: Moisture_Sensor.c  .generated_files/flags/default/2062aaf3700e5bd6bd8616d973a9990edac0d239 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o.d 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Moisture_Sensor.c  -o ${OBJECTDIR}/Moisture_Sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Moisture_Sensor.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/ota_event_stub.o: ota_event_stub.c  .generated_files/flags/default/80e166d65d0cdc3c21d3dfc8e55f63c3b8e02616 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/ota_event_stub.o.d 
	@${RM} ${OBJECTDIR}/ota_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ota_event_stub.c  -o ${OBJECTDIR}/ota_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/ota_event_stub.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/stubs.o: stubs.c  .generated_files/flags/default/252d3bb9d8294d734ffa240033c7d073181bc067 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/stubs.o.d 
	@${RM} ${OBJECTDIR}/stubs.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  stubs.c  -o ${OBJECTDIR}/stubs.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/stubs.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wf_mcu_driver_stub.o: wf_mcu_driver_stub.c  .generated_files/flags/default/d1d30bcc9634fdfcfa5b7ecad0c68bf4cd32fc9f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wf_mcu_driver_stub.o.d 
	@${RM} ${OBJECTDIR}/wf_mcu_driver_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wf_mcu_driver_stub.c  -o ${OBJECTDIR}/wf_mcu_driver_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wf_mcu_driver_stub.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi_event_stub.o: wifi_event_stub.c  .generated_files/flags/default/7471bdfeccfd40b633a30914770d51a3179bc27a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wifi_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi_event_stub.c  -o ${OBJECTDIR}/wifi_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi_event_stub.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi_lib.o: wifi_lib.c  .generated_files/flags/default/cb22cade0380d817162cb4341d679ec2ac93df20 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wifi_lib.o.d 
	@${RM} ${OBJECTDIR}/wifi_lib.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi_lib.c  -o ${OBJECTDIR}/wifi_lib.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi_lib.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_asic.o: winc1500/src/wf_asic.c  .generated_files/flags/default/3915773f5d85e31b8b223ff377b3d3bc13ed2b24 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_asic.c  -o ${OBJECTDIR}/winc1500/src/wf_asic.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_asic.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_hif.o: winc1500/src/wf_hif.c  .generated_files/flags/default/c7f841a11440588d2c9077b9a907ee1911c1dd62 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_hif.c  -o ${OBJECTDIR}/winc1500/src/wf_hif.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_hif.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_ota.o: winc1500/src/wf_ota.c  .generated_files/flags/default/b074fd37992f19bfe55ed1b998e9eb9bc75e4493 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_ota.c  -o ${OBJECTDIR}/winc1500/src/wf_ota.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_ota.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_socket.o: winc1500/src/wf_socket.c  .generated_files/flags/default/50894d6565435e997c4dcde804a8c4bd57fda402 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_socket.c  -o ${OBJECTDIR}/winc1500/src/wf_socket.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_socket.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi.o: winc1500/src/wf_spi.c  .generated_files/flags/default/d6c33bf0c44d8dbe526cd16054ecdb8a3b26efad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi.c  -o ${OBJECTDIR}/winc1500/src/wf_spi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi_flash.o: winc1500/src/wf_spi_flash.c  .generated_files/flags/default/a7b236bdb81baafc6a683816898d7277498523f8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi_flash.c  -o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_utils.o: winc1500/src/wf_utils.c  .generated_files/flags/default/fdbea5f9b9b2e281ce9e24ef4a9803c02f7edc0b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_utils.c  -o ${OBJECTDIR}/winc1500/src/wf_utils.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_utils.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_wifi.o: winc1500/src/wf_wifi.c  .generated_files/flags/default/b9ab8b8cf9a0b95f911d3fb41d700846a8a5b8bf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_wifi.c  -o ${OBJECTDIR}/winc1500/src/wf_wifi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_wifi.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/b75cb58960036b24a141ac237aef989d5b4329d2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/127119cb4ef9dc14a2eabe555f6a62cd2866c23d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"      -g -D__DEBUG     -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/777186bfbd11b72705e10ee7fe8a7f71a79d4621 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/6fb394c4d333f87d9ca2f957fae6dd2c73156c74 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/50c24574816869d40eecbe39e7dc95ac53dfcd9d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/def4c6046d96e89ff807e31286d7e019c11be007 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/9cf6fde149afa069cd92e48720d3cc0c1011fa3a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/spi1.o: mcc_generated_files/spi1.c  .generated_files/flags/default/a62ae5ee8a4a13901e4ce082ded7dd7b4ca08935 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/spi1.c  -o ${OBJECTDIR}/mcc_generated_files/spi1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/spi1.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/55b4014255b00994a88f542bb7b36afec8f518fd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr1.o: mcc_generated_files/tmr1.c  .generated_files/flags/default/4558b3fcb3a7237bf517b6461e64d52ee63d82fb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr1.c  -o ${OBJECTDIR}/mcc_generated_files/tmr1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr1.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/bb93a2c150cde1bdd704a8758f810a4d5e75d63 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/7a60267fca3b3cfbce3a9701bf0ba193a9cfd23a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Moisture_Sensor.o: Moisture_Sensor.c  .generated_files/flags/default/8a213b52be1a63469466f3cd234ebc11497f8cc0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o.d 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Moisture_Sensor.c  -o ${OBJECTDIR}/Moisture_Sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Moisture_Sensor.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/ota_event_stub.o: ota_event_stub.c  .generated_files/flags/default/3d425d83b61f3ab6001b13839757c3883521326f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/ota_event_stub.o.d 
	@${RM} ${OBJECTDIR}/ota_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ota_event_stub.c  -o ${OBJECTDIR}/ota_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/ota_event_stub.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/stubs.o: stubs.c  .generated_files/flags/default/def760fd7511901e92b07a4488612266b879beaf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/stubs.o.d 
	@${RM} ${OBJECTDIR}/stubs.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  stubs.c  -o ${OBJECTDIR}/stubs.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/stubs.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wf_mcu_driver_stub.o: wf_mcu_driver_stub.c  .generated_files/flags/default/1d6a26164bebab30a77523207065e1d0d2859d46 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wf_mcu_driver_stub.o.d 
	@${RM} ${OBJECTDIR}/wf_mcu_driver_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wf_mcu_driver_stub.c  -o ${OBJECTDIR}/wf_mcu_driver_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wf_mcu_driver_stub.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi_event_stub.o: wifi_event_stub.c  .generated_files/flags/default/28e3664da02f5bb9078a591a344afff7ef869d52 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wifi_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi_event_stub.c  -o ${OBJECTDIR}/wifi_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi_event_stub.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi_lib.o: wifi_lib.c  .generated_files/flags/default/b8f8c54491e4b08a0b8bd8165f67227543855541 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/wifi_lib.o.d 
	@${RM} ${OBJECTDIR}/wifi_lib.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi_lib.c  -o ${OBJECTDIR}/wifi_lib.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi_lib.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_asic.o: winc1500/src/wf_asic.c  .generated_files/flags/default/428f98a8045c041010d4c7b833ae75e51c8c0d2a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_asic.c  -o ${OBJECTDIR}/winc1500/src/wf_asic.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_asic.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_hif.o: winc1500/src/wf_hif.c  .generated_files/flags/default/639b37e0e1730c8fb950f5c291cd76c4366c2533 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_hif.c  -o ${OBJECTDIR}/winc1500/src/wf_hif.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_hif.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_ota.o: winc1500/src/wf_ota.c  .generated_files/flags/default/fd664a94d85c0ce453864fbc42164745f743cb21 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_ota.c  -o ${OBJECTDIR}/winc1500/src/wf_ota.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_ota.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_socket.o: winc1500/src/wf_socket.c  .generated_files/flags/default/b1ca8ee4fe8a2a1a085408eac6f7e46d82808d91 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_socket.c  -o ${OBJECTDIR}/winc1500/src/wf_socket.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_socket.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi.o: winc1500/src/wf_spi.c  .generated_files/flags/default/ba6ff95994cbb43a47058fed358893795a48825a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi.c  -o ${OBJECTDIR}/winc1500/src/wf_spi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi_flash.o: winc1500/src/wf_spi_flash.c  .generated_files/flags/default/bad3e3f331cacfba55b7289f0fa210d637e98b3f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi_flash.c  -o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_utils.o: winc1500/src/wf_utils.c  .generated_files/flags/default/870f622249d4fd861132aac4ce208c83e8c0c850 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_utils.c  -o ${OBJECTDIR}/winc1500/src/wf_utils.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_utils.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_wifi.o: winc1500/src/wf_wifi.c  .generated_files/flags/default/6b55dfe62f990a7202a29f26da66fcae816cff7e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_wifi.c  -o ${OBJECTDIR}/winc1500/src/wf_wifi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_wifi.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/464d49eb7f4208a53d3dc32c2c2f083cf813c35e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/eb69f91920ec309d2ea0e160794a4317ef18c8c2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/2e8ff8707826230a6ae3c605b2f277329c49295f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/fb4f769d3aae41dc6ed7dc351d3bc7f08aba5104 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  lcdDisplay/djolibASM.s  -o ${OBJECTDIR}/lcdDisplay/djolibASM.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/lcdDisplay/djolibASM.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/b254a4555e57498cb8341007786b86740e5622af .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/6963db1c883c7c059c458fb8601b463aa951c54e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  lcdDisplay/djolibASM.s  -o ${OBJECTDIR}/lcdDisplay/djolibASM.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/lcdDisplay/djolibASM.o.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemblePreproc
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -D__DEBUG=__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,,,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D__DEBUG=__DEBUG,,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	
else
${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,,,--defsym=__MPLAB_BUILD=1,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	${MP_CC_DIR}/xc16-bin2hex ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} -a  -omf=elf   -mdfp="${DFP_DIR}/xc16" 
	
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
