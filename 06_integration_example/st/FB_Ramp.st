(*******************************************************************************
* Name		: FB_Ramp
* Project	: ST Programming And Design Patterns
* Brief		: Time Based Setpoint Ramp With Separate Up And Down Rates
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Time Based Setpoint Ramp With Separate Up And Down Rates

FUNCTION_BLOCK FB_Ramp

VAR_INPUT

	i_xEnable		: BOOL;			// Ramp Active, FALSE Ramps Down To Zero
	i_rTarget		: REAL;			// Target Value
	i_rRateUp		: REAL := 10;	// Rise Rate (Units Per Second)
	i_rRateDown		: REAL := 20;	// Fall Rate (Units Per Second)

END_VAR

VAR_OUTPUT

	o_rOutput		: REAL;	// Ramped Value
	o_xAtTarget		: BOOL;	// Output Reached The Target

END_VAR

VAR

	l_tLastCall		: TIME;	// Time Of The Previous Call
	l_rDeltaSeconds	: REAL;	// Seconds Since The Previous Call
	l_rGoal			: REAL;	// Target After Enable Check
	l_rStep			: REAL;	// Allowed Change This Call
	l_xFirstCall	: BOOL := TRUE;	// No Previous Call Time Yet

END_VAR


// Real Elapsed Time Makes The Rate Independent Of The Task Cycle
IF l_xFirstCall THEN

	l_rDeltaSeconds	:= 0;
	l_xFirstCall	:= FALSE;

ELSE

	l_rDeltaSeconds := TIME_TO_REAL(TIME() - l_tLastCall) / 1000.0;

END_IF

l_tLastCall := TIME();

IF i_xEnable THEN

	l_rGoal := i_rTarget;

ELSE

	l_rGoal := 0;

END_IF

IF o_rOutput < l_rGoal THEN

	l_rStep		:= ABS(i_rRateUp) * l_rDeltaSeconds;
	o_rOutput	:= MIN(o_rOutput + l_rStep, l_rGoal);

ELSIF o_rOutput > l_rGoal THEN

	l_rStep		:= ABS(i_rRateDown) * l_rDeltaSeconds;
	o_rOutput	:= MAX(o_rOutput - l_rStep, l_rGoal);

END_IF

o_xAtTarget := o_rOutput = l_rGoal;
