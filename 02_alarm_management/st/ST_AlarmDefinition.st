(*******************************************************************************
* Name		: ST_AlarmDefinition
* Project	: ST Programming And Design Patterns
* Brief		: Static Data Of One Alarm
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Static Data Of One Alarm

TYPE ST_AlarmDefinition :
STRUCT

	sText		: STRING(60);		// Alarm Text
	eClass		: EN_AlarmClass;	// Priority Class
	xLatching	: BOOL;				// Stays Active Until Acknowledged

END_STRUCT
END_TYPE
