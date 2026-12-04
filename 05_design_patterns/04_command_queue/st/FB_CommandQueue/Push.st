(*******************************************************************************
* Name		: Push
* Project	: ST Programming And Design Patterns
* Brief		: Add A Command At The End, FALSE If Full
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Add A Command At The End, FALSE If Full

METHOD Push : BOOL

VAR_INPUT

	i_stCommand	: ST_Command;	// Command To Add

END_VAR


IF l_uiCount >= c_uiSize THEN

	l_udiLost	:= l_udiLost + 1;
	Push		:= FALSE;
	RETURN;

END_IF

// The Write Index Wraps Around The End Of The Buffer
l_astBuffer[(l_uiHead + l_uiCount) MOD c_uiSize]	:= i_stCommand;
l_uiCount											:= l_uiCount + 1;
Push												:= TRUE;
