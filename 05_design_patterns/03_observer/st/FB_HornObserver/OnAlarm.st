(*******************************************************************************
* Name		: OnAlarm
* Project	: ST Programming And Design Patterns
* Brief		: Count Active Alarms And Drive The Horn
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Count Active Alarms And Drive The Horn

METHOD OnAlarm

VAR_INPUT

	i_uiAlarm	: UINT;	// Alarm Number
	i_xActive	: BOOL;	// TRUE = Raised, FALSE = Cleared

END_VAR


IF i_xActive THEN

	o_uiActive := o_uiActive + 1;

ELSIF o_uiActive > 0 THEN

	o_uiActive := o_uiActive - 1;

END_IF

o_xHorn := o_uiActive > 0;
