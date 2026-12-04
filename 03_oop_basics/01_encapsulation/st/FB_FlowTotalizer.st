(*******************************************************************************
* Name		: FB_FlowTotalizer
* Project	: ST Programming And Design Patterns
* Brief		: Flow Totalizer With Private State
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Flow Totalizer With Private State

FUNCTION_BLOCK FB_FlowTotalizer

VAR_INPUT

	i_xEnable		: BOOL;	// Count While TRUE
	i_rFlowRate		: REAL;	// Flow Rate (l/min)
	i_xReset		: BOOL;	// Reset The Batch Volume

END_VAR

VAR_OUTPUT

	o_rBatchVolume	: REAL;	// Volume Since Last Reset (l)
	o_rTotalVolume	: REAL;	// Volume Since Start, Never Reset (l)

END_VAR

VAR

	l_tLastCall		: TIME;	// System Time Of The Previous Call
	l_tElapsed		: TIME;	// Time Since The Previous Call
	l_rIncrement	: REAL;	// Volume Added In This Call (l)
	l_xFirstCall	: BOOL := TRUE;	// No Previous Call Yet

END_VAR


// The Caller Only Sees Inputs And Outputs; Timing And Sums Stay Inside
l_tElapsed	:= TIME() - l_tLastCall;
l_tLastCall	:= TIME();

IF l_xFirstCall THEN

	l_tElapsed		:= T#0MS;
	l_xFirstCall	:= FALSE;

END_IF

IF i_xEnable AND i_rFlowRate > 0 THEN

	l_rIncrement	:= i_rFlowRate * TIME_TO_REAL(l_tElapsed) / 60000.0;
	o_rBatchVolume	:= o_rBatchVolume + l_rIncrement;
	o_rTotalVolume	:= o_rTotalVolume + l_rIncrement;

END_IF

IF i_xReset THEN

	o_rBatchVolume := 0;

END_IF
