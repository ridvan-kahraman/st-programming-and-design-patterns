(*******************************************************************************
* Name		: Wash
* Project	: ST Programming And Design Patterns
* Brief		: Spray Detergent With Closed Drain For 2 s
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Spray Detergent With Closed Drain For 2 s

METHOD Wash : BOOL


o_xDrainValve		:= FALSE;
o_xDetergentPump	:= TRUE;
l_tonStep(IN := TRUE, PT := T#2S);
Wash				:= l_tonStep.Q;

IF Wash THEN

	o_xDetergentPump := FALSE;
	l_tonStep(IN := FALSE);

END_IF
