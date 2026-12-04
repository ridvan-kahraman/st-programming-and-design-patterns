(*******************************************************************************
* Name		: FB_AlarmManager
* Project	: ST Programming And Design Patterns
* Brief		: Alarm Table With Latch, Acknowledge And Priority List
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Alarm Table With Latch, Acknowledge And Priority List

FUNCTION_BLOCK FB_AlarmManager

VAR_INPUT

	i_axConditions	: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF BOOL;	// Alarm Conditions From The Process
	i_xAcknowledge	: BOOL;											// Acknowledge All (Rising Edge)

END_VAR

VAR_OUTPUT

	o_astStatus			: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF ST_AlarmStatus;	// Status Per Alarm
	o_auiActiveList		: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF UINT;				// Active Alarm Numbers, Highest Class First
	o_uiActiveCount		: UINT;		// Active Alarms
	o_uiUnackedCount	: UINT;		// Unacknowledged Alarms
	o_xFaultActive		: BOOL;		// At Least One Fault Active
	o_xHorn				: BOOL;		// Horn: New Warning Or Fault Not Yet Acknowledged

END_VAR

VAR

	l_axLastConditions	: ARRAY[1..GVL_Alarms.c_uiAlarmCount] OF BOOL;	// Conditions Of The Previous Cycle
	l_rtAcknowledge		: R_TRIG;		// Acknowledge Edge
	l_uiIndex			: UINT;			// Loop Index
	l_iClass			: INT;			// Class Loop Index

END_VAR


l_rtAcknowledge(CLK := i_xAcknowledge);

// 1. Update Every Alarm From Its Condition
FOR l_uiIndex := 1 TO GVL_Alarms.c_uiAlarmCount DO

	// New Occurrence On The Rising Edge Of The Condition
	IF i_axConditions[l_uiIndex] AND NOT l_axLastConditions[l_uiIndex] THEN

		o_astStatus[l_uiIndex].xActive			:= TRUE;
		o_astStatus[l_uiIndex].xUnacknowledged	:= TRUE;
		o_astStatus[l_uiIndex].udiOccurrences	:= o_astStatus[l_uiIndex].udiOccurrences + 1;

	END_IF

	// Acknowledge Clears The Flag; A Latching Alarm Also Clears Once The Condition Is Gone
	IF l_rtAcknowledge.Q THEN

		o_astStatus[l_uiIndex].xUnacknowledged := FALSE;

	END_IF

	IF NOT i_axConditions[l_uiIndex] THEN

		IF NOT GVL_Alarms.c_astAlarmTable[l_uiIndex].xLatching OR NOT o_astStatus[l_uiIndex].xUnacknowledged THEN

			o_astStatus[l_uiIndex].xActive := FALSE;

		END_IF

	END_IF

	l_axLastConditions[l_uiIndex] := i_axConditions[l_uiIndex];

END_FOR

// 2. Build The Active List: Faults First, Then Warnings, Then Info
o_uiActiveCount		:= 0;
o_uiUnackedCount	:= 0;
o_xFaultActive		:= FALSE;
o_xHorn				:= FALSE;

FOR l_iClass := EN_AlarmClass.Fault TO EN_AlarmClass.Info BY -1 DO

	FOR l_uiIndex := 1 TO GVL_Alarms.c_uiAlarmCount DO

		IF o_astStatus[l_uiIndex].xActive AND (GVL_Alarms.c_astAlarmTable[l_uiIndex].eClass = l_iClass) THEN

			o_uiActiveCount						:= o_uiActiveCount + 1;
			o_auiActiveList[o_uiActiveCount]	:= l_uiIndex;

		END_IF

	END_FOR

END_FOR

// Clear The Unused Tail Of The List
FOR l_uiIndex := o_uiActiveCount + 1 TO GVL_Alarms.c_uiAlarmCount DO

	o_auiActiveList[l_uiIndex] := 0;

END_FOR

// 3. Summary Outputs
FOR l_uiIndex := 1 TO GVL_Alarms.c_uiAlarmCount DO

	IF o_astStatus[l_uiIndex].xUnacknowledged THEN

		o_uiUnackedCount := o_uiUnackedCount + 1;

		IF GVL_Alarms.c_astAlarmTable[l_uiIndex].eClass <> EN_AlarmClass.Info THEN

			o_xHorn := TRUE;

		END_IF

	END_IF

	IF o_astStatus[l_uiIndex].xActive AND (GVL_Alarms.c_astAlarmTable[l_uiIndex].eClass = EN_AlarmClass.Fault) THEN

		o_xFaultActive := TRUE;

	END_IF

END_FOR
