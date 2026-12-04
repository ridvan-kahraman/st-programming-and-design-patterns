(*******************************************************************************
* Name		: GVL_Alarms
* Project	: ST Programming And Design Patterns
* Brief		: Alarm Table Of The Filling Station
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Alarm Table Of The Filling Station

{attribute 'qualified_only'}
VAR_GLOBAL CONSTANT
	
	c_uiAlarmCount	: UINT := 6;	// Number Of Alarms In The Table
	
	c_astAlarmTable	: ARRAY[1..c_uiAlarmCount] OF ST_AlarmDefinition := [
		(sText := 'Tank T100 Level High',				eClass := EN_AlarmClass.Warning,	xLatching := FALSE),
		(sText := 'Tank T100 Float Switch High High',	eClass := EN_AlarmClass.Fault,		xLatching := TRUE),
		(sText := 'Feed Pump P101 Overload',			eClass := EN_AlarmClass.Fault,		xLatching := TRUE),
		(sText := 'Level Transmitter LT101 Signal Bad',	eClass := EN_AlarmClass.Warning,	xLatching := FALSE),
		(sText := 'Valve V101 Or V102 Fault',			eClass := EN_AlarmClass.Fault,		xLatching := TRUE),
		(sText := 'Emergency Stop Pressed',				eClass := EN_AlarmClass.Fault,		xLatching := TRUE)];	// Alarm Definitions
	
END_VAR
