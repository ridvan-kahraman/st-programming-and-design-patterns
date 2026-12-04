(*******************************************************************************
* Name		: OnAlarm
* Project	: ST Programming And Design Patterns
* Brief		: Add One Line To The Event Log
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Add One Line To The Event Log

METHOD OnAlarm

VAR_INPUT

	i_uiAlarm	: UINT;	// Alarm Number
	i_xActive	: BOOL;	// TRUE = Raised, FALSE = Cleared

END_VAR


// Shift The Older Events Down
FOR l_uiIndex := 5 TO 2 BY -1 DO

	o_asEvents[l_uiIndex] := o_asEvents[l_uiIndex - 1];

END_FOR

IF i_xActive THEN

	o_asEvents[1] := CONCAT('Alarm ', CONCAT(UINT_TO_STRING(i_uiAlarm), ' Raised'));

ELSE

	o_asEvents[1] := CONCAT('Alarm ', CONCAT(UINT_TO_STRING(i_uiAlarm), ' Cleared'));

END_IF

o_udiTotal := o_udiTotal + 1;
