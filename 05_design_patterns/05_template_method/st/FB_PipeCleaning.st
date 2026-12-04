(*******************************************************************************
* Name		: FB_PipeCleaning
* Project	: ST Programming And Design Patterns
* Brief		: Pipe Cleaning By Circulation
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Pipe Cleaning By Circulation

FUNCTION_BLOCK FB_PipeCleaning EXTENDS FB_CleaningCycle

VAR_INPUT

	i_rTemperature	: REAL;			// Cleaning Liquid Temperature (Degrees C)
	i_rWashTemp		: REAL := 70;	// Temperature Needed For The Wash (Degrees C)

END_VAR

VAR_OUTPUT

	o_xCirculationPump	: BOOL;	// Circulation Pump
	o_xHeater			: BOOL;	// Liquid Heater
	o_xFlushValve		: BOOL;	// Fresh Water Flush Valve

END_VAR

VAR

	l_tonStep	: TON;	// Step Timer

END_VAR


// Run The Template Of The Base FB
SUPER^();
