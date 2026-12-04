(*******************************************************************************
* Name		: Pop
* Project	: ST Programming And Design Patterns
* Brief		: Take The Oldest Command, FALSE If Empty
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Take The Oldest Command, FALSE If Empty

METHOD Pop : BOOL

VAR_OUTPUT

	o_stCommand	: ST_Command;	// Oldest Command

END_VAR


IF l_uiCount = 0 THEN

	o_stCommand.eType	:= EN_CommandType.None;
	Pop					:= FALSE;
	RETURN;

END_IF

o_stCommand	:= l_astBuffer[l_uiHead];
l_uiHead	:= (l_uiHead + 1) MOD c_uiSize;
l_uiCount	:= l_uiCount - 1;
Pop			:= TRUE;
