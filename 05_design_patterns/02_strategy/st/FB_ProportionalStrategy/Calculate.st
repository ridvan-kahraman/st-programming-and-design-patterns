(*******************************************************************************
* Name		: Calculate
* Project	: ST Programming And Design Patterns
* Brief		: Output Proportional To The Error, Limited To 0 - 100 %
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Output Proportional To The Error, Limited To 0 - 100 %

METHOD Calculate : REAL

VAR_INPUT

	i_rSetpoint	: REAL;	// Setpoint
	i_rActual	: REAL;	// Actual Value

END_VAR


Calculate := LIMIT(0.0, i_rGain * (i_rSetpoint - i_rActual), 100.0);
