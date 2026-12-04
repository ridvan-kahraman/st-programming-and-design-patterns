(*******************************************************************************
* Name		: FB_ProportionalStrategy
* Project	: ST Programming And Design Patterns
* Brief		: Proportional Control With Output Limits
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Proportional Control With Output Limits

FUNCTION_BLOCK FB_ProportionalStrategy IMPLEMENTS I_ControlStrategy

VAR_INPUT

	i_rGain	: REAL := 10;	// Output Percent Per Unit Of Error

END_VAR


// The Behaviour Lives In The Calculate Method
