(*******************************************************************************
* Name		: FB_Motor
* Project	: ST Programming And Design Patterns
* Brief		: Base Motor With Start Stop And Feedback Check
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Base Motor With Start Stop And Feedback Check

FUNCTION_BLOCK FB_Motor

VAR_INPUT

	i_xStart		: BOOL;				// Start Command (Edge)
	i_xStop			: BOOL;				// Stop Command, Has Priority
	i_xFeedback		: BOOL;				// Contactor Feedback
	i_xResetFault	: BOOL;				// Reset Fault
	i_tFeedbackTime	: TIME := T#2S;		// Max Time Until Feedback

END_VAR

VAR_OUTPUT

	o_xRun			: BOOL;				// Contactor Output
	o_xFault		: BOOL;				// Feedback Fault
	o_udiStarts		: UDINT;			// Number Of Starts

END_VAR

VAR

	l_rtStart		: R_TRIG;			// Start Edge
	l_tonFeedback	: TON;				// Feedback Supervision

END_VAR


l_rtStart(CLK := i_xStart);

// Start On Edge, Stop And Fault Have Priority
IF l_rtStart.Q AND NOT o_xFault THEN

	o_xRun		:= TRUE;
	o_udiStarts	:= o_udiStarts + 1;

END_IF

IF i_xStop OR o_xFault THEN

	o_xRun := FALSE;

END_IF

// Feedback Must Follow The Output Within The Supervision Time
l_tonFeedback(IN := o_xRun <> i_xFeedback, PT := i_tFeedbackTime);

IF l_tonFeedback.Q THEN

	o_xFault := TRUE;

END_IF

IF i_xResetFault AND NOT l_tonFeedback.Q THEN

	o_xFault := FALSE;

END_IF
