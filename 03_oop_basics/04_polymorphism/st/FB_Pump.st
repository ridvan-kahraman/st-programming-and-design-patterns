(*******************************************************************************
* Name		: FB_Pump
* Project	: ST Programming And Design Patterns
* Brief		: Speed Controlled Pump
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Speed Controlled Pump

FUNCTION_BLOCK FB_Pump EXTENDS FB_Actuator

VAR_INPUT

	i_rSpeed	: REAL := 80;	// Speed When Active (%)

END_VAR

VAR_OUTPUT

	o_rSpeedReference	: REAL;	// Speed Reference To The Drive (%)

END_VAR

