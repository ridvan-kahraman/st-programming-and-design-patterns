(*******************************************************************************
* Name		: ST_AlarmStatus
* Project	: ST Programming And Design Patterns
* Brief		: Runtime Data Of One Alarm
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Runtime Data Of One Alarm

TYPE ST_AlarmStatus :
STRUCT

	xActive			: BOOL;		// Alarm Active
	xUnacknowledged	: BOOL;		// Waiting For Acknowledge
	udiOccurrences	: UDINT;	// Number Of Times Raised

END_STRUCT
END_TYPE
