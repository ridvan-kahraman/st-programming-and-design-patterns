(*******************************************************************************
* Name		: PreRinse
* Project	: ST Programming And Design Patterns
* Brief		: Flush The Pipes With Fresh Water For 1 s
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Flush The Pipes With Fresh Water For 1 s

METHOD PreRinse : BOOL


o_xFlushValve	:= TRUE;
l_tonStep(IN := TRUE, PT := T#1S);
PreRinse		:= l_tonStep.Q;

IF PreRinse THEN

	o_xFlushValve := FALSE;
	l_tonStep(IN := FALSE);

END_IF
