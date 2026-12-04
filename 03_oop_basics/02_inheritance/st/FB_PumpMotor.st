(*******************************************************************************
* Name		: FB_PumpMotor
* Project	: ST Programming And Design Patterns
* Brief		: Pump Motor With Speed And Dry Run Protection
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Pump Motor With Speed And Dry Run Protection

FUNCTION_BLOCK FB_PumpMotor EXTENDS FB_Motor

VAR_INPUT

	i_rSpeedSetpoint	: REAL;	// Speed Setpoint (0 - 100 %)
	i_xLowLevel			: BOOL;	// Suction Tank Low Level, Pump Must Not Run Dry

END_VAR

VAR_OUTPUT

	o_rSpeedReference	: REAL;	// Speed Reference To The Drive (0 - 100 %)

END_VAR


// Everything From FB_Motor Runs First
SUPER^();

// Added Behaviour: Dry Run Protection And Speed Reference
IF i_xLowLevel THEN

	o_xRun := FALSE;

END_IF

IF o_xRun THEN

	o_rSpeedReference := LIMIT(0.0, i_rSpeedSetpoint, 100.0);

ELSE

	o_rSpeedReference := 0;

END_IF
