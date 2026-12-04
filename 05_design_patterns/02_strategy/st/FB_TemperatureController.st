(*******************************************************************************
* Name		: FB_TemperatureController
* Project	: ST Programming And Design Patterns
* Brief		: Controller That Delegates The Algorithm To A Strategy
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Controller That Delegates The Algorithm To A Strategy

FUNCTION_BLOCK FB_TemperatureController

VAR_INPUT

	i_iStrategy		: I_ControlStrategy;	// Algorithm To Use
	i_rSetpoint		: REAL;					// Temperature Setpoint (Degrees C)
	i_rActual		: REAL;					// Measured Temperature (Degrees C)

END_VAR

VAR_OUTPUT

	o_rHeaterPower	: REAL;		// Heater Power (%)
	o_xNoStrategy	: BOOL;		// No Strategy Assigned

END_VAR


// The Controller Does Not Know Which Algorithm It Runs
o_xNoStrategy := i_iStrategy = 0;

IF o_xNoStrategy THEN

	o_rHeaterPower := 0;

ELSE

	o_rHeaterPower := i_iStrategy.Calculate(i_rSetpoint := i_rSetpoint, i_rActual := i_rActual);

END_IF
