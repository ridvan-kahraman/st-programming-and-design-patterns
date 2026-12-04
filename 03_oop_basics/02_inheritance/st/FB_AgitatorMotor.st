(*******************************************************************************
* Name		: FB_AgitatorMotor
* Project	: ST Programming And Design Patterns
* Brief		: Agitator Motor With Maximum Run Time
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Agitator Motor With Maximum Run Time

FUNCTION_BLOCK FB_AgitatorMotor EXTENDS FB_Motor

VAR_INPUT

	i_tMaxRunTime	: TIME := T#10S;	// Agitator Stops After This Time

END_VAR

VAR_OUTPUT

	o_xTimeElapsed	: BOOL;				// Stopped By The Run Time Limit

END_VAR

VAR

	l_tonRunTime	: TON;				// Run Time Limit

END_VAR


SUPER^();

// Added Behaviour: Stop After The Maximum Run Time
l_tonRunTime(IN := o_xRun, PT := i_tMaxRunTime);

IF l_tonRunTime.Q THEN

	o_xRun			:= FALSE;
	o_xTimeElapsed	:= TRUE;

ELSIF l_rtStart.Q THEN

	o_xTimeElapsed	:= FALSE;

END_IF
