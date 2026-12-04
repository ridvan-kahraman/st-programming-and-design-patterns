(*******************************************************************************
* Name		: FB_TankCleaning
* Project	: ST Programming And Design Patterns
* Brief		: Tank Cleaning With Spray Ball
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Tank Cleaning With Spray Ball

FUNCTION_BLOCK FB_TankCleaning EXTENDS FB_CleaningCycle

VAR_OUTPUT

	o_xWaterValve		: BOOL;	// Water Valve To Spray Ball
	o_xDetergentPump	: BOOL;	// Detergent Dosing Pump
	o_xDrainValve		: BOOL;	// Tank Drain Valve

END_VAR

VAR

	l_tonStep	: TON;	// Step Timer

END_VAR


// Run The Template Of The Base FB
SUPER^();
