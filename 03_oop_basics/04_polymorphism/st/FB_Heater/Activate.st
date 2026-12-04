(*******************************************************************************
* Name		: Activate
* Project	: ST Programming And Design Patterns
* Brief		: Switch On Only When Covered With Water
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Switch On Only When Covered With Water

METHOD Activate : BOOL


o_udiCommands := o_udiCommands + 1;

IF i_xWaterPresent THEN

	o_xContactor	:= TRUE;
	o_xActive		:= TRUE;

END_IF

Activate := o_xActive;
