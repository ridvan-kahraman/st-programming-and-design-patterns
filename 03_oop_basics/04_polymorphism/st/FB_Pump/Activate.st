(*******************************************************************************
* Name		: Activate
* Project	: ST Programming And Design Patterns
* Brief		: Start The Pump At Its Set Speed
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Start The Pump At Its Set Speed

METHOD Activate : BOOL


o_rSpeedReference	:= i_rSpeed;
o_xActive			:= TRUE;
o_udiCommands		:= o_udiCommands + 1;
Activate			:= TRUE;
