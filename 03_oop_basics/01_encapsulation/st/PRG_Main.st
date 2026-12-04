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

	fbFT101			: FB_FlowTotalizer;	// Totalizer Filling Line 1
	fbFT102			: FB_FlowTotalizer;	// Totalizer Filling Line 2

	xLine1Running	: BOOL;				// Filling Line 1 Running
	xLine2Running	: BOOL;				// Filling Line 2 Running
	rLine1Flow		: REAL := 120;		// Filling Line 1 Flow (l/min)
	rLine2Flow		: REAL := 60;		// Filling Line 2 Flow (l/min)
	xResetBatches	: BOOL;				// Reset Both Batch Volumes

	rLine1Batch		: REAL;				// Filling Line 1 Batch Volume (l)
	rLine2Batch		: REAL;				// Filling Line 2 Batch Volume (l)

END_VAR


// Two Instances Of One FB: Each Keeps Its Own Hidden State
fbFT101(
	i_xEnable		:= xLine1Running,
	i_rFlowRate		:= rLine1Flow,
	i_xReset		:= xResetBatches,
	o_rBatchVolume	=> rLine1Batch);

fbFT102(
	i_xEnable		:= xLine2Running,
	i_rFlowRate		:= rLine2Flow,
	i_xReset		:= xResetBatches,
	o_rBatchVolume	=> rLine2Batch);
