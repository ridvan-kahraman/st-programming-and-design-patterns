(*******************************************************************************
* Name		: FB_HornObserver
* Project	: ST Programming And Design Patterns
* Brief		: Sounds The Horn While Alarms Are Active
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Sounds The Horn While Alarms Are Active

FUNCTION_BLOCK FB_HornObserver IMPLEMENTS I_AlarmObserver

VAR_OUTPUT

	o_xHorn		: BOOL;	// Horn Output
	o_uiActive	: UINT;	// Active Alarms Seen

END_VAR


// Updated Only Through OnAlarm
