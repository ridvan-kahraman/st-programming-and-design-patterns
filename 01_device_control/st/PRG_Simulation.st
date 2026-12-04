(*******************************************************************************
* Name		: PRG_Simulation
* Project	: ST Programming And Design Patterns
* Brief		: Plant Simulation Of The Limit Switches
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Plant Simulation Of The Limit Switches

PROGRAM PRG_Simulation

VAR

	xEnable			: BOOL := TRUE;	// Simulation Active
	xV101Stuck		: BOOL;			// Simulate A Stuck Inlet Valve
	tonV101Open		: TON;			// V101 Travel To Open
	tonV101Close	: TON;			// V101 Travel To Closed
	tonV102Close	: TON;			// V102 Travel To Closed

END_VAR


IF xEnable THEN

	// V101: Spring Return, Two Limit Switches, Travels In 1 s
	tonV101Open(IN := GVL_Io.g_xV101Coil AND NOT xV101Stuck, PT := T#1S);
	tonV101Close(IN := NOT GVL_Io.g_xV101Coil AND NOT xV101Stuck, PT := T#1S);
	GVL_Io.g_xV101OpenLimit		:= tonV101Open.Q;
	GVL_Io.g_xV101ClosedLimit	:= tonV101Close.Q;

	// V102: Spring Return, Closed Limit Switch Only
	tonV102Close(IN := NOT GVL_Io.g_xV102Coil, PT := T#500MS);
	GVL_Io.g_xV102ClosedLimit	:= tonV102Close.Q;

END_IF
