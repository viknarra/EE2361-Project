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
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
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
SOURCEFILES_QUOTED_IF_SPACED=Moisture_Sensor.c pwm.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/Moisture_Sensor.o ${OBJECTDIR}/pwm.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o
POSSIBLE_DEPFILES=${OBJECTDIR}/Moisture_Sensor.o.d ${OBJECTDIR}/pwm.o.d ${OBJECTDIR}/lcdDisplay/djolibASM.o.d ${OBJECTDIR}/lcdDisplay/djolibC.o.d ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/Moisture_Sensor.o ${OBJECTDIR}/pwm.o ${OBJECTDIR}/lcdDisplay/djolibASM.o ${OBJECTDIR}/lcdDisplay/djolibC.o ${OBJECTDIR}/lcdDisplay/lcdanimations.o

# Source Files
SOURCEFILES=Moisture_Sensor.c pwm.c lcdDisplay/djolibASM.s lcdDisplay/djolibC.c lcdDisplay/lcdanimations.c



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
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=24FJ64GA002
MP_LINKER_FILE_OPTION=,--script=p24FJ64GA002.gld
# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/Moisture_Sensor.o: Moisture_Sensor.c  .generated_files/flags/default/66e924504d050b1bf00fab1e668083a36fdb49c6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o.d 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Moisture_Sensor.c  -o ${OBJECTDIR}/Moisture_Sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Moisture_Sensor.o.d"      -g -D__DEBUG -D__MPLAB_DEBUGGER_SNAP=1    -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/pwm.o: pwm.c  .generated_files/flags/default/ba8a2c86d04323c68f3aef013d5133a7a9e76c99 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/pwm.o.d 
	@${RM} ${OBJECTDIR}/pwm.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  pwm.c  -o ${OBJECTDIR}/pwm.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/pwm.o.d"      -g -D__DEBUG -D__MPLAB_DEBUGGER_SNAP=1    -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/74b15707a24455a79abac5a35ced3819b6c78997 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"      -g -D__DEBUG -D__MPLAB_DEBUGGER_SNAP=1    -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/307520fda29bcc37c2ceaf2d075cb05ff69f3d24 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"      -g -D__DEBUG -D__MPLAB_DEBUGGER_SNAP=1    -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/Moisture_Sensor.o: Moisture_Sensor.c  .generated_files/flags/default/af785b8fba4346bb0559c43686493e510bd5c2fa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o.d 
	@${RM} ${OBJECTDIR}/Moisture_Sensor.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Moisture_Sensor.c  -o ${OBJECTDIR}/Moisture_Sensor.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Moisture_Sensor.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/pwm.o: pwm.c  .generated_files/flags/default/9e3b1e8b6e7c935b720c311110a6abad8e6a0069 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/pwm.o.d 
	@${RM} ${OBJECTDIR}/pwm.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  pwm.c  -o ${OBJECTDIR}/pwm.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/pwm.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/djolibC.o: lcdDisplay/djolibC.c  .generated_files/flags/default/25009c71edcaf6f0c0473fcf98095837d9b03428 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibC.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/djolibC.c  -o ${OBJECTDIR}/lcdDisplay/djolibC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/djolibC.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/lcdDisplay/lcdanimations.o: lcdDisplay/lcdanimations.c  .generated_files/flags/default/74d352f0c3d94285fdb95d9fc206f3cea3662828 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/lcdanimations.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  lcdDisplay/lcdanimations.c  -o ${OBJECTDIR}/lcdDisplay/lcdanimations.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/lcdDisplay/lcdanimations.o.d"        -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"${PROJECT_DIR}/lcdDisplay" -I"${PROJECT_DIR}/mcc_generated_files" -I"winc1500" -I"winc1500/src" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/1a1d29859330fa6cb1907c3027874047b8c3a95a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/lcdDisplay" 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o.d 
	@${RM} ${OBJECTDIR}/lcdDisplay/djolibASM.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  lcdDisplay/djolibASM.s  -o ${OBJECTDIR}/lcdDisplay/djolibASM.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG -D__MPLAB_DEBUGGER_SNAP=1  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/lcdDisplay/djolibASM.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,--defsym=__MPLAB_DEBUGGER_SNAP=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/lcdDisplay/djolibASM.o: lcdDisplay/djolibASM.s  .generated_files/flags/default/7c13db8f2d1a9e8594b103cb0b65f635ae1eca3b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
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
${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -D__DEBUG=__DEBUG -D__MPLAB_DEBUGGER_SNAP=1  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)   -mreserve=data@0x800:0x81F -mreserve=data@0x820:0x821 -mreserve=data@0x822:0x823 -mreserve=data@0x824:0x825 -mreserve=data@0x826:0x84F   -Wl,,,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D__DEBUG=__DEBUG,--defsym=__MPLAB_DEBUGGER_SNAP=1,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	
else
${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,,,--defsym=__MPLAB_BUILD=1,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	${MP_CC_DIR}\\xc16-bin2hex ${DISTDIR}/EE2361_Project.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} -a  -omf=elf   -mdfp="${DFP_DIR}/xc16" 
	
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
