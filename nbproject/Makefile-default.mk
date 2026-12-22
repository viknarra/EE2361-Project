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
SOURCEFILES_QUOTED_IF_SPACED=winc1500/src/wf_asic.c winc1500/src/wf_hif.c winc1500/src/wf_ota.c winc1500/src/wf_socket.c winc1500/src/wf_spi.c winc1500/src/wf_spi_flash.c winc1500/src/wf_utils.c winc1500/src/wf_wifi.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c mcc_generated_files/clock.c mcc_generated_files/ext_int.c mcc_generated_files/interrupt_manager.c mcc_generated_files/mcc.c mcc_generated_files/pin_manager.c mcc_generated_files/spi1.c mcc_generated_files/system.c mcc_generated_files/tmr1.c mcc_generated_files/traps.c mcc_generated_files/uart2.c mcc_generated_files/where_was_i.s wifi/wf_mcu_driver_stub.c wifi/ota_event_stub.c wifi/wifi_event_stub.c wifi/wifi_lib.c main.c moisture_sensor/moisture_sensor.c pwm/pwm.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/winc1500/src/wf_asic.o ${OBJECTDIR}/winc1500/src/wf_hif.o ${OBJECTDIR}/winc1500/src/wf_ota.o ${OBJECTDIR}/winc1500/src/wf_socket.o ${OBJECTDIR}/winc1500/src/wf_spi.o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o ${OBJECTDIR}/winc1500/src/wf_utils.o ${OBJECTDIR}/winc1500/src/wf_wifi.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/spi1.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/tmr1.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o ${OBJECTDIR}/wifi/ota_event_stub.o ${OBJECTDIR}/wifi/wifi_event_stub.o ${OBJECTDIR}/wifi/wifi_lib.o ${OBJECTDIR}/main.o ${OBJECTDIR}/moisture_sensor/moisture_sensor.o ${OBJECTDIR}/pwm/pwm.o
POSSIBLE_DEPFILES=${OBJECTDIR}/winc1500/src/wf_asic.o.d ${OBJECTDIR}/winc1500/src/wf_hif.o.d ${OBJECTDIR}/winc1500/src/wf_ota.o.d ${OBJECTDIR}/winc1500/src/wf_socket.o.d ${OBJECTDIR}/winc1500/src/wf_spi.o.d ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d ${OBJECTDIR}/winc1500/src/wf_utils.o.d ${OBJECTDIR}/winc1500/src/wf_wifi.o.d ${OBJECTDIR}/lcdDisplay/djolibASM.o.d ${OBJECTDIR}/lcdDisplay/djolibC.o.d ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d ${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/ext_int.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/spi1.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/tmr1.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o.d ${OBJECTDIR}/wifi/ota_event_stub.o.d ${OBJECTDIR}/wifi/wifi_event_stub.o.d ${OBJECTDIR}/wifi/wifi_lib.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/moisture_sensor/moisture_sensor.o.d ${OBJECTDIR}/pwm/pwm.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/winc1500/src/wf_asic.o ${OBJECTDIR}/winc1500/src/wf_hif.o ${OBJECTDIR}/winc1500/src/wf_ota.o ${OBJECTDIR}/winc1500/src/wf_socket.o ${OBJECTDIR}/winc1500/src/wf_spi.o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o ${OBJECTDIR}/winc1500/src/wf_utils.o ${OBJECTDIR}/winc1500/src/wf_wifi.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/spi1.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/tmr1.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o ${OBJECTDIR}/wifi/ota_event_stub.o ${OBJECTDIR}/wifi/wifi_event_stub.o ${OBJECTDIR}/wifi/wifi_lib.o ${OBJECTDIR}/main.o ${OBJECTDIR}/moisture_sensor/moisture_sensor.o ${OBJECTDIR}/pwm/pwm.o

# Source Files
SOURCEFILES=winc1500/src/wf_asic.c winc1500/src/wf_hif.c winc1500/src/wf_ota.c winc1500/src/wf_socket.c winc1500/src/wf_spi.c winc1500/src/wf_spi_flash.c winc1500/src/wf_utils.c winc1500/src/wf_wifi.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c mcc_generated_files/clock.c mcc_generated_files/ext_int.c mcc_generated_files/interrupt_manager.c mcc_generated_files/mcc.c mcc_generated_files/pin_manager.c mcc_generated_files/spi1.c mcc_generated_files/system.c mcc_generated_files/tmr1.c mcc_generated_files/traps.c mcc_generated_files/uart2.c mcc_generated_files/where_was_i.s wifi/wf_mcu_driver_stub.c wifi/ota_event_stub.c wifi/wifi_event_stub.c wifi/wifi_lib.c main.c moisture_sensor/moisture_sensor.c pwm/pwm.c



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
${OBJECTDIR}/winc1500/src/wf_asic.o: winc1500/src/wf_asic.c  .generated_files/flags/default/6081da37d55e318e6921b6d84e5223a35f72b7c4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_asic.c  -o ${OBJECTDIR}/winc1500/src/wf_asic.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_asic.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_hif.o: winc1500/src/wf_hif.c  .generated_files/flags/default/fbb53facbca6b48c6d1298f6c48376fb04137dc9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_hif.c  -o ${OBJECTDIR}/winc1500/src/wf_hif.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_hif.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_ota.o: winc1500/src/wf_ota.c  .generated_files/flags/default/88554f7aec9767d912f5b11b9e10d5dec629b2c9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_ota.c  -o ${OBJECTDIR}/winc1500/src/wf_ota.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_ota.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_socket.o: winc1500/src/wf_socket.c  .generated_files/flags/default/4814149592ec93f4e456a639f9e2b716a8e33394 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_socket.c  -o ${OBJECTDIR}/winc1500/src/wf_socket.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_socket.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi.o: winc1500/src/wf_spi.c  .generated_files/flags/default/b3baad55a4e063083e922450e63768e2f25b9cf7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi.c  -o ${OBJECTDIR}/winc1500/src/wf_spi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi_flash.o: winc1500/src/wf_spi_flash.c  .generated_files/flags/default/224e7ddccd0cc5dfefdd79e2d2faf06799e28cec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi_flash.c  -o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_utils.o: winc1500/src/wf_utils.c  .generated_files/flags/default/c5960d271499d0fbce4c248b0286355e258af3cd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_utils.c  -o ${OBJECTDIR}/winc1500/src/wf_utils.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_utils.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_wifi.o: winc1500/src/wf_wifi.c  .generated_files/flags/default/48e9b39aed8e1521d8e54b176d3d2c199e075088 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_wifi.c  -o ${OBJECTDIR}/winc1500/src/wf_wifi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_wifi.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/f1587203a0305635c25758e4add7e653799bb98b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/7ddbdac1e170d0fedab8e9cc99129897bca08a93 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/254e4d11ee490d910ae9ac6a474e15350389e491 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/eab0e171151aebf87664b4bc662093b7ec8b6481 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/8f525e751dde6ec98157f7188e351c18e9ee99a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/2b41861446e17ec7374add12e52b7e2a9a8907d4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/9820172ea8a9725e5231b1188f9144d52418a6d5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/spi1.o: mcc_generated_files/spi1.c  .generated_files/flags/default/1abcd3f15fc3c75c37c9d1a372afe5690089de37 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/spi1.c  -o ${OBJECTDIR}/mcc_generated_files/spi1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/spi1.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/b80305933b2da6d82641cac15b842bd0c88b58a8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr1.o: mcc_generated_files/tmr1.c  .generated_files/flags/default/9a8ce63bac789b9d61be7ddfa496416958938172 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr1.c  -o ${OBJECTDIR}/mcc_generated_files/tmr1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr1.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/dbef9501ffa962cb6695e745e4c69a98d5934559 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/8ce9a4129289786ef3a7dce6605d834b5c4d8e01 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wf_mcu_driver_stub.o: wifi/wf_mcu_driver_stub.c  .generated_files/flags/default/8fc0b2cb07e6077f7b65b15e811180b0bdd5f79a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wf_mcu_driver_stub.c  -o ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wf_mcu_driver_stub.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/ota_event_stub.o: wifi/ota_event_stub.c  .generated_files/flags/default/16ddeeb18351a564df87f060f51e309c94890eab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/ota_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/ota_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/ota_event_stub.c  -o ${OBJECTDIR}/wifi/ota_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/ota_event_stub.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wifi_event_stub.o: wifi/wifi_event_stub.c  .generated_files/flags/default/199c182f93cc990c20120e9b1df53302d61419bb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wifi_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/wifi_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wifi_event_stub.c  -o ${OBJECTDIR}/wifi/wifi_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wifi_event_stub.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wifi_lib.o: wifi/wifi_lib.c  .generated_files/flags/default/da6d4e919d13fb5cca75ca64710285ef71679103 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wifi_lib.o.d 
	@${RM} ${OBJECTDIR}/wifi/wifi_lib.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wifi_lib.c  -o ${OBJECTDIR}/wifi/wifi_lib.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wifi_lib.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/36cdba9d4541e497b17544f3110c8e521e7c964b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/moisture_sensor/moisture_sensor.o: moisture_sensor/moisture_sensor.c  .generated_files/flags/default/fce9ea01d01de92b0410631c7738d9b748ca6a60 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/moisture_sensor" 
	@${RM} ${OBJECTDIR}/moisture_sensor/moisture_sensor.o.d 
	@${RM} ${OBJECTDIR}/moisture_sensor/moisture_sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  moisture_sensor/moisture_sensor.c  -o ${OBJECTDIR}/moisture_sensor/moisture_sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/moisture_sensor/moisture_sensor.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/pwm/pwm.o: pwm/pwm.c  .generated_files/flags/default/28031ce1db83851fc127180face908a6207431a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/pwm" 
	@${RM} ${OBJECTDIR}/pwm/pwm.o.d 
	@${RM} ${OBJECTDIR}/pwm/pwm.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  pwm/pwm.c  -o ${OBJECTDIR}/pwm/pwm.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/pwm/pwm.o.d"      -g -D__DEBUG     -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/winc1500/src/wf_asic.o: winc1500/src/wf_asic.c  .generated_files/flags/default/39d5081eed7cf89f633d06f7aecf387545ca489a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_asic.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_asic.c  -o ${OBJECTDIR}/winc1500/src/wf_asic.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_asic.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_hif.o: winc1500/src/wf_hif.c  .generated_files/flags/default/24ae33beaf7f0aebc0a07e55c4ac527cf7f5c58e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_hif.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_hif.c  -o ${OBJECTDIR}/winc1500/src/wf_hif.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_hif.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_ota.o: winc1500/src/wf_ota.c  .generated_files/flags/default/9628f1e6b89fe4ce657056f7f7cabff780ad559e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_ota.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_ota.c  -o ${OBJECTDIR}/winc1500/src/wf_ota.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_ota.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_socket.o: winc1500/src/wf_socket.c  .generated_files/flags/default/2c7bc0d5cac18445fbc992fcf0084d3eeedceb30 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_socket.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_socket.c  -o ${OBJECTDIR}/winc1500/src/wf_socket.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_socket.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi.o: winc1500/src/wf_spi.c  .generated_files/flags/default/e9680717574113c0955f39c91943946a96c6729a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi.c  -o ${OBJECTDIR}/winc1500/src/wf_spi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_spi_flash.o: winc1500/src/wf_spi_flash.c  .generated_files/flags/default/7e0a56e2f624202dd838fdaad4e827dc00c3b228 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_spi_flash.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_spi_flash.c  -o ${OBJECTDIR}/winc1500/src/wf_spi_flash.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_spi_flash.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_utils.o: winc1500/src/wf_utils.c  .generated_files/flags/default/5073f639b0eabd179b658f6be7e1f546b7b2aecd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_utils.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_utils.c  -o ${OBJECTDIR}/winc1500/src/wf_utils.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_utils.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/winc1500/src/wf_wifi.o: winc1500/src/wf_wifi.c  .generated_files/flags/default/72dd9d7953b2ed94453758ec2290d534ac6a5e1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/winc1500/src" 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o.d 
	@${RM} ${OBJECTDIR}/winc1500/src/wf_wifi.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  winc1500/src/wf_wifi.c  -o ${OBJECTDIR}/winc1500/src/wf_wifi.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/winc1500/src/wf_wifi.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/dd24ac9e808903217759f25aab25e5be90b62918 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/93a605900f0003c24cd44b89753b72c3af76df9c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/c22d95a29cfaade83814c4db514d48c7fe19dfa2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/932cde0c8e9a107492eca037221e009cdb06bda7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/f33330ff76df61ec2c1405865a76d642cd8b587d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/c016d4da8ffa8ffe3af4f56f4ed2e3e7af377d7e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/dc61f49404467c6fc1810840cbc85d0daf9d0993 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/spi1.o: mcc_generated_files/spi1.c  .generated_files/flags/default/3aa2c614e525a62f4d9ca8d3751e2d5f591627b4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/spi1.c  -o ${OBJECTDIR}/mcc_generated_files/spi1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/spi1.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/7e3ef9bad5190fa8d5d8888b087eb5096b8b780e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr1.o: mcc_generated_files/tmr1.c  .generated_files/flags/default/671333f14888ed775e0555a8f3a314fa7d47d709 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr1.c  -o ${OBJECTDIR}/mcc_generated_files/tmr1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr1.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/2749e1a0ff645afb46fd5ef8e2e4fff8930e6ab6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/5d46587a03e4c685adb5177ede50272c5d354645 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wf_mcu_driver_stub.o: wifi/wf_mcu_driver_stub.c  .generated_files/flags/default/76cb4374203782490177d2689ebdb4ce8b3cad91 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wf_mcu_driver_stub.c  -o ${OBJECTDIR}/wifi/wf_mcu_driver_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wf_mcu_driver_stub.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/ota_event_stub.o: wifi/ota_event_stub.c  .generated_files/flags/default/47ee2c59457fb03f454ad19777e05d80534c2524 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/ota_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/ota_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/ota_event_stub.c  -o ${OBJECTDIR}/wifi/ota_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/ota_event_stub.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wifi_event_stub.o: wifi/wifi_event_stub.c  .generated_files/flags/default/a86a50f2aa8bbc8c44d154494728312465a63966 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wifi_event_stub.o.d 
	@${RM} ${OBJECTDIR}/wifi/wifi_event_stub.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wifi_event_stub.c  -o ${OBJECTDIR}/wifi/wifi_event_stub.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wifi_event_stub.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/wifi/wifi_lib.o: wifi/wifi_lib.c  .generated_files/flags/default/64d260da3c1116ebfc649851b5814d5e64fb3099 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/wifi" 
	@${RM} ${OBJECTDIR}/wifi/wifi_lib.o.d 
	@${RM} ${OBJECTDIR}/wifi/wifi_lib.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  wifi/wifi_lib.c  -o ${OBJECTDIR}/wifi/wifi_lib.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/wifi/wifi_lib.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/8fd5f0c488a0f9d959a22fe9f5e5abc6297f5543 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/moisture_sensor/moisture_sensor.o: moisture_sensor/moisture_sensor.c  .generated_files/flags/default/f89e6e27ecfe3f1c007a871e739f6612bd5ed241 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/moisture_sensor" 
	@${RM} ${OBJECTDIR}/moisture_sensor/moisture_sensor.o.d 
	@${RM} ${OBJECTDIR}/moisture_sensor/moisture_sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  moisture_sensor/moisture_sensor.c  -o ${OBJECTDIR}/moisture_sensor/moisture_sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/moisture_sensor/moisture_sensor.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/pwm/pwm.o: pwm/pwm.c  .generated_files/flags/default/1f908674ee3516c95d9c282574706bffffe7cdc4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/pwm" 
	@${RM} ${OBJECTDIR}/pwm/pwm.o.d 
	@${RM} ${OBJECTDIR}/pwm/pwm.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  pwm/pwm.c  -o ${OBJECTDIR}/pwm/pwm.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/pwm/pwm.o.d"        -g -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"winc1500" -I"winc1500/src" -I"mcc_generated_files" -I"lcdDisplay" -I"pwm" -I"wifi" -I"moisture_sensor" -I"client" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/7ea9d88a2661c797c426a05b0d885038bed04f97 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  lcdDisplay/djolibASM.s  -o ${OBJECTDIR}/lcdDisplay/djolibASM.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG   -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/lcdDisplay/djolibASM.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/2428c3d22259898f08267915d8f0cd27c86306b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG   -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/3dbfdb511a7ccb05b8c2fc381419b4fc609732b3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  lcdDisplay/djolibASM.s  -o ${OBJECTDIR}/lcdDisplay/djolibASM.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/lcdDisplay/djolibASM.o.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/5cd794382c671c0aca2415ba1cce3fc30a1fb6ed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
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
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -D__DEBUG=__DEBUG   -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,,,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D__DEBUG=__DEBUG,,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	
else
${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,,,--defsym=__MPLAB_BUILD=1,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	${MP_CC_DIR}/xc16-bin2hex ${DISTDIR}/EE2361-Project.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} -a    -mdfp="${DFP_DIR}/xc16" 
	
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
