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

	fbTankCleaning	: FB_TankCleaning;	// Cleaning Of Tank T100
	fbPipeCleaning	: FB_PipeCleaning;	// Cleaning Of The Fill Line
	xStartTank		: BOOL;				// Start Tank Cleaning
	xStartPipe		: BOOL;				// Start Pipe Cleaning
	rLiquidTemp		: REAL := 20;		// Simulated Cleaning Liquid Temperature (Degrees C)

END_VAR


fbTankCleaning(i_xStart := xStartTank);
fbPipeCleaning(i_xStart := xStartPipe, i_rTemperature := rLiquidTemp);

// Simple Plant Model For The Heater
IF fbPipeCleaning.o_xHeater THEN

	rLiquidTemp := rLiquidTemp + 2;

ELSIF rLiquidTemp > 20 THEN

	rLiquidTemp := rLiquidTemp - 0.05;

END_IF
