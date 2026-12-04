(*******************************************************************************
* Name		: FB_EventLogObserver
* Project	: ST Programming And Design Patterns
* Brief		: Keeps The Last Five Alarm Events
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Keeps The Last Five Alarm Events

FUNCTION_BLOCK FB_EventLogObserver IMPLEMENTS I_AlarmObserver

VAR_OUTPUT

	o_asEvents	: ARRAY[1..5] OF STRING(30);	// Newest Event First
	o_udiTotal	: UDINT;						// Events Logged Since Start

END_VAR

VAR

	l_uiIndex	: UINT;	// Loop Index

END_VAR


// Updated Only Through OnAlarm
