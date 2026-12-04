(*******************************************************************************
* Name		: PRG_Main
* Project	: ST Programming And Design Patterns
* Brief		: Main Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Main Program

PROGRAM PRG_Main

VAR

	fbOnOff			: FB_OnOffStrategy;			// On Off Algorithm
	fbProportional	: FB_ProportionalStrategy;	// Proportional Algorithm
	fbController	: FB_TemperatureController;	// Tank T100 Temperature Controller

	xUseProportional	: BOOL;			// Select The Proportional Algorithm
	iStrategy			: I_ControlStrategy;	// Active Algorithm
	rSetpoint			: REAL := 60;	// Temperature Setpoint (Degrees C)
	rTemperature		: REAL := 20;	// Simulated Temperature (Degrees C)

END_VAR


// Swap The Algorithm At Runtime Without Touching The Controller
IF xUseProportional THEN

	iStrategy := fbProportional;

ELSE

	iStrategy := fbOnOff;

END_IF

fbController(
	i_iStrategy	:= iStrategy,
	i_rSetpoint	:= rSetpoint,
	i_rActual	:= rTemperature);

// Simple Plant Model: Heating Minus Heat Loss
rTemperature := rTemperature + fbController.o_rHeaterPower * 0.01 - (rTemperature - 20) * 0.01;
