(*******************************************************************************
* Name		: PRG_Main
* Project	: ST Programming And Design Patterns
* Brief		: Main Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Main Program

PROGRAM PRG_Main

VAR

	fbSequence	: FB_FillSequence;	// Batch Fill Sequence Of Tank T100
	xStart		: BOOL;				// Operator Start
	xAbort		: BOOL;				// Operator Abort
	rLevel		: REAL;				// Simulated Tank Level (%)

END_VAR


fbSequence(
	i_xStart	:= xStart,
	i_xAbort	:= xAbort,
	i_rLevel	:= rLevel);

// Simple Plant Model: 1 % Per Cycle In, 2 % Per Cycle Out
IF fbSequence.o_xInletValve THEN

	rLevel := MIN(rLevel + 1, 100);

END_IF

IF fbSequence.o_xDrainValve THEN

	rLevel := MAX(rLevel - 2, 0);

END_IF
