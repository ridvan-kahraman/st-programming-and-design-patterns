(*******************************************************************************
* Name		: OnAlarm
* Project	: ST Programming And Design Patterns
* Brief		: Called By The Publisher On Every Alarm Change
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Called By The Publisher On Every Alarm Change

METHOD OnAlarm

VAR_INPUT

	i_uiAlarm	: UINT;	// Alarm Number
	i_xActive	: BOOL;	// TRUE = Raised, FALSE = Cleared

END_VAR
