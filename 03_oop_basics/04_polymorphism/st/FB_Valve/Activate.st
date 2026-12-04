(*******************************************************************************
* Name		: Activate
* Project	: ST Programming And Design Patterns
* Brief		: Open The Valve
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Open The Valve

METHOD Activate : BOOL


o_xOpenCoil		:= TRUE;
o_xActive		:= TRUE;
o_udiCommands	:= o_udiCommands + 1;
Activate		:= TRUE;
