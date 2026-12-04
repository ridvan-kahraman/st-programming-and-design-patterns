(*******************************************************************************
* Name		: PRG_Main
* Project	: ST Programming And Design Patterns
* Brief		: Filling Station: Signals, Devices, Alarms And Sequence
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Filling Station: Signals, Devices, Alarms And Sequence

PROGRAM PRG_Main

VAR

	// Signal Conditioning
	fbFloatSwitch	: FB_Debounce;		// LSHH101 Filter
	rLevel			: REAL;				// Tank Level (%)
	xLevelSignalBad	: BOOL;				// LT101 Out Of Range

	// Devices
	fbV101			: FB_TwoPositionDevice;	// Inlet Valve V101
	fbV102			: FB_TwoPositionDevice;	// Drain Valve V102
	fbP101Ramp		: FB_Ramp;				// Feed Pump P101 Speed Ramp
	stV101Config	: ST_DeviceConfig := (eFeedback := EN_FeedbackMode.Both, eDrive := EN_DriveMode.SpringReturn, tTravelTime := T#2S);		// V101 Configuration
	stV102Config	: ST_DeviceConfig := (eFeedback := EN_FeedbackMode.ClosedOnly, eDrive := EN_DriveMode.SpringReturn, tTravelTime := T#2S);	// V102 Configuration

	// Alarms And Sequence
	fbAlarms		: FB_AlarmManager;	// Station Alarms
	axConditions	: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF BOOL;	// Alarm Conditions
	fbSequence		: FB_BatchSequence;	// Batch Sequence

	// Operator
	xStart			: BOOL;				// Start Batch
	xAcknowledge	: BOOL;				// Acknowledge Alarms
	rPumpSpeed		: REAL := 80;		// Pump Speed Setpoint (%)

END_VAR


// 1. Inputs
rLevel := FN_ScaleAnalog(i_iRaw := GVL_Io.g_iLevelRaw, i_rEuMin := 0, i_rEuMax := 100, o_xUnderRange => xLevelSignalBad);

fbFloatSwitch(i_xRaw := GVL_Io.g_xFloatSwitchHigh, i_tOnDelay := T#100MS, i_tOffDelay := T#1S);

// 2. Alarms, In The Order Of The Alarm Table
axConditions[1] := rLevel >= 85;
axConditions[2] := fbFloatSwitch.o_xOut;
axConditions[3] := GVL_Io.g_xPumpOverload;
axConditions[4] := xLevelSignalBad;
axConditions[5] := (fbV101.o_eState = EN_DeviceState.Fault) OR (fbV102.o_eState = EN_DeviceState.Fault);
axConditions[6] := GVL_Io.g_xEmergencyStop;

fbAlarms(i_axConditions := axConditions, i_xAcknowledge := xAcknowledge);

// 3. Sequence
fbSequence(
	i_xStart		:= xStart,
	i_xFaultActive	:= fbAlarms.o_xFaultActive,
	i_rLevel		:= rLevel,
	i_xInletOpen	:= fbV101.o_xIsOpen,
	i_xInletClosed	:= fbV101.o_xIsClosed,
	i_xPumpStopped	:= fbP101Ramp.o_rOutput = 0);

// 4. Devices
fbV101(
	i_xOpen			:= fbSequence.o_xOpenInlet,
	i_xOpenLimit	:= GVL_Io.g_xV101OpenLimit,
	i_xClosedLimit	:= GVL_Io.g_xV101ClosedLimit,
	i_xReset		:= xAcknowledge,
	i_stConfig		:= stV101Config,
	o_xOpenOutput	=> GVL_Io.g_xV101Coil);

fbV102(
	i_xOpen			:= fbSequence.o_xOpenDrain,
	i_xClosedLimit	:= GVL_Io.g_xV102ClosedLimit,
	i_xReset		:= xAcknowledge,
	i_stConfig		:= stV102Config,
	o_xOpenOutput	=> GVL_Io.g_xV102Coil);

// The Pump Is Hard Stopped By A Fault, Otherwise It Ramps
fbP101Ramp(
	i_xEnable	:= fbSequence.o_xRunPump,
	i_rTarget	:= rPumpSpeed,
	i_rRateUp	:= 40,
	i_rRateDown	:= 80);

IF fbAlarms.o_xFaultActive THEN

	GVL_Io.g_rP101Speed := 0;

ELSE

	GVL_Io.g_rP101Speed := fbP101Ramp.o_rOutput;

END_IF
