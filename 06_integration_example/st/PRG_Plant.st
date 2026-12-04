(*******************************************************************************
* Name		: PRG_Plant
* Project	: ST Programming And Design Patterns
* Brief		: Plant Simulation Of Valves, Pump And Tank
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Plant Simulation Of Valves, Pump And Tank

PROGRAM PRG_Plant

VAR

	xEnable			: BOOL := TRUE;	// Simulation Active
	rLevel			: REAL;			// Simulated Level (%)
	tonV101Open		: TON;			// V101 Travel To Open
	tonV101Close	: TON;			// V101 Travel To Closed
	tonV102Close	: TON;			// V102 Travel To Closed

END_VAR


IF xEnable THEN

	tonV101Open(IN := GVL_Io.g_xV101Coil, PT := T#500MS);
	tonV101Close(IN := NOT GVL_Io.g_xV101Coil, PT := T#500MS);
	tonV102Close(IN := NOT GVL_Io.g_xV102Coil, PT := T#500MS);
	GVL_Io.g_xV101OpenLimit		:= tonV101Open.Q;
	GVL_Io.g_xV101ClosedLimit	:= tonV101Close.Q;
	GVL_Io.g_xV102ClosedLimit	:= tonV102Close.Q;

	// Inflow Needs An Open Inlet And A Running Pump; Outflow Through The Drain
	IF GVL_Io.g_xV101OpenLimit THEN

		rLevel := rLevel + GVL_Io.g_rP101Speed * 0.005;

	END_IF

	IF NOT GVL_Io.g_xV102ClosedLimit THEN

		rLevel := rLevel - 0.6;

	END_IF

	rLevel					:= LIMIT(0.0, rLevel, 100.0);
	GVL_Io.g_iLevelRaw		:= REAL_TO_INT(rLevel * 276.48);
	GVL_Io.g_xFloatSwitchHigh	:= rLevel >= 97;

END_IF
