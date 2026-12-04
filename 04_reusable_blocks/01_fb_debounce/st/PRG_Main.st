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

	fbLevelSwitch	: FB_Debounce;	// Tank T100 Float Switch, Slow Release Against Waves
	fbDoorSwitch	: FB_Debounce;	// Cabinet Door Switch, Fast Response

	xLevelRaw		: BOOL;			// Raw Float Switch
	xDoorRaw		: BOOL;			// Raw Door Switch
	xLevelHigh		: BOOL;			// Filtered Float Switch
	xDoorOpen		: BOOL;			// Filtered Door Switch

END_VAR


fbLevelSwitch(
	i_xRaw		:= xLevelRaw,
	i_tOnDelay	:= T#200MS,
	i_tOffDelay	:= T#1S,
	o_xOut		=> xLevelHigh);

fbDoorSwitch(
	i_xRaw		:= xDoorRaw,
	i_tOnDelay	:= T#20MS,
	i_tOffDelay	:= T#20MS,
	o_xOut		=> xDoorOpen);
