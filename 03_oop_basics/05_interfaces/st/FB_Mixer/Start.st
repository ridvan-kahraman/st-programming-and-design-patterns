(*******************************************************************************
* Name		: Start
* Project	: ST Programming And Design Patterns
* Brief		: Start The Device
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Start The Device

METHOD Start : BOOL


// Refuse To Start With The Door Open
l_xRunning	:= i_xDoorClosed;
Start		:= l_xRunning;
