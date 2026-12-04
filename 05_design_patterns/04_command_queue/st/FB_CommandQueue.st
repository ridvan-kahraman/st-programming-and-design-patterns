(*******************************************************************************
* Name		: FB_CommandQueue
* Project	: ST Programming And Design Patterns
* Brief		: First In First Out Ring Buffer Of Commands
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// First In First Out Ring Buffer Of Commands

FUNCTION_BLOCK FB_CommandQueue

VAR CONSTANT

	c_uiSize	: UINT := 8;	// Queue Capacity

END_VAR

VAR

	l_astBuffer	: ARRAY[0..c_uiSize - 1] OF ST_Command;	// Ring Buffer
	l_uiHead	: UINT;		// Index Of The Oldest Entry
	l_uiCount	: UINT;		// Entries In The Queue
	l_udiLost	: UDINT;	// Commands Rejected Because The Queue Was Full

END_VAR


// The Queue Has No Cyclic Work, Only Methods
