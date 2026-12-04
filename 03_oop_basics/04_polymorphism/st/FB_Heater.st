(*******************************************************************************
* Name		: FB_Heater
* Project	: ST Programming And Design Patterns
* Brief		: Tank Heater With Water Interlock
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Tank Heater With Water Interlock

FUNCTION_BLOCK FB_Heater EXTENDS FB_Actuator

VAR_INPUT

	i_xWaterPresent	: BOOL;	// Heater Is Covered With Water

END_VAR

VAR_OUTPUT

	o_xContactor	: BOOL;	// Heater Contactor

END_VAR


// Drop Out If The Water Level Falls While Heating
IF NOT i_xWaterPresent THEN

	Deactivate();

END_IF
