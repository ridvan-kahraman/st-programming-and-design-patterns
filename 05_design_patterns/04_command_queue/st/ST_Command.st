(*******************************************************************************
* Name		: ST_Command
* Project	: ST Programming And Design Patterns
* Brief		: One Queued Command
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// One Queued Command

TYPE ST_Command :
STRUCT

	eType		: EN_CommandType;	// What To Do
	rParameter	: REAL;				// Speed (%) Or Wait Time (s)

END_STRUCT
END_TYPE
