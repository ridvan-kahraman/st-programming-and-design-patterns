(*******************************************************************************
* Name		: PRG_Main
* Project	: ST Programming And Design Patterns
* Brief		: Main Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Main Program

PROGRAM PRG_Main

VAR

	fbAlarms		: FB_AlarmManager;	// Station Alarm Manager

	rLevel			: REAL := 50;		// Tank T100 Level (%)
	xPumpOverload	: BOOL;				// P101 Overload Relay Tripped
	xFilterDirty	: BOOL;				// F101 Differential Pressure Switch
	rAirPressure	: REAL := 6;		// Instrument Air Pressure (bar)
	xEmergencyStop	: BOOL;				// Emergency Stop Pressed
	xAcknowledge	: BOOL;				// Operator Acknowledge

	axConditions	: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF BOOL;	// Alarm Conditions
	sTopAlarm		: STRING(60);		// Text Of The Highest Priority Active Alarm

END_VAR


// Alarm Conditions, In The Order Of The Alarm Table
axConditions[1] := rLevel >= 85;
axConditions[2] := rLevel >= 95;
axConditions[3] := xPumpOverload;
axConditions[4] := xFilterDirty;
axConditions[5] := rAirPressure < 4;
axConditions[6] := xEmergencyStop;

fbAlarms(
	i_axConditions	:= axConditions,
	i_xAcknowledge	:= xAcknowledge);

IF fbAlarms.o_uiActiveCount > 0 THEN

	sTopAlarm := GVL_Alarms.c_astAlarmTable[fbAlarms.o_auiActiveList[1]].sText;

ELSE

	sTopAlarm := '';

END_IF
