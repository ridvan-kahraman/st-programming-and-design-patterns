(*******************************************************************************
* Name		: FB_OnOffStrategy
* Project	: ST Programming And Design Patterns
* Brief		: On Off Control With Hysteresis
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// On Off Control With Hysteresis

FUNCTION_BLOCK FB_OnOffStrategy IMPLEMENTS I_ControlStrategy

VAR_INPUT

	i_rHysteresis	: REAL := 2;	// Switching Band Around The Setpoint

END_VAR

VAR

	l_xOn	: BOOL;	// Present Output State

END_VAR


// The Behaviour Lives In The Calculate Method
