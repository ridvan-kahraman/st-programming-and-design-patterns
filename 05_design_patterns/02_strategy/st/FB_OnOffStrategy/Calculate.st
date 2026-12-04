(*******************************************************************************
* Name		: Calculate
* Project	: ST Programming And Design Patterns
* Brief		: Full Output Below The Band, Zero Above It
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Full Output Below The Band, Zero Above It

METHOD Calculate : REAL

VAR_INPUT

	i_rSetpoint	: REAL;	// Setpoint
	i_rActual	: REAL;	// Actual Value

END_VAR


IF i_rActual < i_rSetpoint - i_rHysteresis / 2 THEN

	l_xOn := TRUE;

ELSIF i_rActual > i_rSetpoint + i_rHysteresis / 2 THEN

	l_xOn := FALSE;

END_IF

IF l_xOn THEN

	Calculate := 100;

ELSE

	Calculate := 0;

END_IF
