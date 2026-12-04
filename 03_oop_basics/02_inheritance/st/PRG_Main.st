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

	fbP101			: FB_PumpMotor;		// Feed Pump P101
	xP101Start		: BOOL;				// P101 Start
	xP101Stop		: BOOL;				// P101 Stop
	xTankLowLevel	: BOOL;				// Feed Tank Low Level
	rP101Speed		: REAL := 75;		// P101 Speed Setpoint (%)

	fbM201			: FB_AgitatorMotor;	// Agitator M201
	xM201Start		: BOOL;				// M201 Start

END_VAR


// Simulated Contactor Feedback: Follows The Output
fbP101(
	i_xStart			:= xP101Start,
	i_xStop				:= xP101Stop,
	i_xFeedback			:= fbP101.o_xRun,
	i_rSpeedSetpoint	:= rP101Speed,
	i_xLowLevel			:= xTankLowLevel);

// Inherited Inputs (i_xStart, i_xFeedback) Plus The Agitator's Own
fbM201(
	i_xStart		:= xM201Start,
	i_xFeedback		:= fbM201.o_xRun,
	i_tMaxRunTime	:= T#3S);
