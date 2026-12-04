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

	fbPumpSpeed		: FB_Ramp;		// Feed Pump P101 Speed Reference
	xRun			: BOOL;			// Pump Run Command
	rSpeedSetpoint	: REAL := 80;	// Speed Setpoint (%)
	rSpeedReference	: REAL;			// Ramped Speed To The Drive (%)

END_VAR


// Soft Start At 20 %/s, Faster Stop At 40 %/s
fbPumpSpeed(
	i_xEnable	:= xRun,
	i_rTarget	:= rSpeedSetpoint,
	i_rRateUp	:= 20,
	i_rRateDown	:= 40,
	o_rOutput	=> rSpeedReference);
