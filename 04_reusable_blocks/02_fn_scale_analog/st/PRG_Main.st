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

	iLevelRaw		: INT := 13824;		// Tank T100 Level Transmitter, 0 - 27648
	iPressureRaw	: INT := 6912;		// Line Pressure Transmitter, 0 - 27648
	iTemperatureRaw	: INT := 5530;		// Tank Temperature, 4 - 20 mA Card With 5530 = 4 mA

	rLevel			: REAL;				// Level (%)
	rPressure		: REAL;				// Pressure (bar)
	rTemperature	: REAL;				// Temperature (Degrees C)
	xLevelBroken	: BOOL;				// Level Signal Out Of Range
	xLevelOver		: BOOL;				// Level Signal Over Range

END_VAR


// Only The Range Inputs Differ, The Function Is The Same
rLevel := FN_ScaleAnalog(
	i_iRaw			:= iLevelRaw,
	i_rEuMin		:= 0,
	i_rEuMax		:= 100,
	o_xUnderRange	=> xLevelBroken,
	o_xOverRange	=> xLevelOver);

rPressure := FN_ScaleAnalog(i_iRaw := iPressureRaw, i_rEuMin := 0, i_rEuMax := 10);

rTemperature := FN_ScaleAnalog(
	i_iRaw		:= iTemperatureRaw,
	i_iRawMin	:= 5530,
	i_iRawMax	:= 27648,
	i_rEuMin	:= -20,
	i_rEuMax	:= 120);
