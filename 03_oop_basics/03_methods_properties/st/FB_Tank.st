(*******************************************************************************
* Name		: FB_Tank
* Project	: ST Programming And Design Patterns
* Brief		: Storage Tank With Methods And Properties
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Storage Tank With Methods And Properties

FUNCTION_BLOCK FB_Tank

VAR_INPUT

	i_rLevel	: REAL;	// Measured Level (0 - 100 %)

END_VAR

VAR_OUTPUT

	o_xHigh		: BOOL;	// Level Above The High Limit

END_VAR

VAR

	l_rCapacity		: REAL := 1000;	// Tank Capacity (l), Read And Written Through Capacity
	l_rHighLimit	: REAL := 90;	// High Limit (%), Read And Written Through HighLimit
	l_udiHighCount	: UDINT;		// Number Of High Level Events
	l_rtHigh		: R_TRIG;		// High Level Edge

END_VAR


o_xHigh := i_rLevel >= l_rHighLimit;

l_rtHigh(CLK := o_xHigh);

IF l_rtHigh.Q THEN

	l_udiHighCount := l_udiHighCount + 1;

END_IF
