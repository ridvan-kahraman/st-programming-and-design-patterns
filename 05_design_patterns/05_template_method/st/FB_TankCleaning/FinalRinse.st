(*******************************************************************************
* Name		: FinalRinse
* Project	: ST Programming And Design Patterns
* Brief		: Spray Water With Open Drain For 1 s
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Spray Water With Open Drain For 1 s

METHOD FinalRinse : BOOL


o_xDrainValve	:= TRUE;
l_tonStep(IN := TRUE, PT := T#1S);
FinalRinse		:= l_tonStep.Q;

IF FinalRinse THEN

	l_tonStep(IN := FALSE);

END_IF
