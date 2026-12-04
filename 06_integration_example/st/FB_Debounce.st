(*******************************************************************************
* Name		: FB_Debounce
* Project	: ST Programming And Design Patterns
* Brief		: Digital Input Filter With Separate On And Off Delays
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Digital Input Filter With Separate On And Off Delays

FUNCTION_BLOCK FB_Debounce

VAR_INPUT

	i_xRaw		: BOOL;				// Raw Input Signal
	i_tOnDelay	: TIME := T#50MS;	// Time The Input Must Stay TRUE
	i_tOffDelay	: TIME := T#50MS;	// Time The Input Must Stay FALSE

END_VAR

VAR_OUTPUT

	o_xOut			: BOOL;		// Filtered Signal
	o_udiBounces	: UDINT;	// Raw Changes That Were Filtered Out

END_VAR

VAR

	l_tonOn		: TON;	// On Delay
	l_tonOff	: TON;	// Off Delay
	l_xLastRaw	: BOOL;	// Raw Input Of The Previous Cycle

END_VAR


l_tonOn(IN := i_xRaw AND NOT o_xOut, PT := i_tOnDelay);
l_tonOff(IN := NOT i_xRaw AND o_xOut, PT := i_tOffDelay);

// Count A Raw Change That Did Not Survive Its Delay
IF (i_xRaw <> l_xLastRaw) AND (i_xRaw = o_xOut) THEN

	o_udiBounces := o_udiBounces + 1;

END_IF

IF l_tonOn.Q THEN

	o_xOut := TRUE;

ELSIF l_tonOff.Q THEN

	o_xOut := FALSE;

END_IF

l_xLastRaw := i_xRaw;
