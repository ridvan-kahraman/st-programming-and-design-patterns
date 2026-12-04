(*******************************************************************************
* Name		: FB_Mixer
* Project	: ST Programming And Design Patterns
* Brief		: Mixer With Guard Door
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Mixer With Guard Door

FUNCTION_BLOCK FB_Mixer IMPLEMENTS I_Device

VAR_INPUT

	i_xDoorClosed	: BOOL;	// Guard Door Closed

END_VAR

VAR_OUTPUT

	o_xMotor		: BOOL;	// Mixer Motor

END_VAR

VAR

	l_xRunning		: BOOL;	// Running State

END_VAR


// Opening The Door Stops The Mixer
IF NOT i_xDoorClosed THEN

	l_xRunning := FALSE;

END_IF

o_xMotor := l_xRunning;
