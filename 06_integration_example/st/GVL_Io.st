(*******************************************************************************
* Name		: GVL_Io
* Project	: ST Programming And Design Patterns
* Brief		: Field Signals Of The Filling Station
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Field Signals Of The Filling Station

{attribute 'qualified_only'}
VAR_GLOBAL

	g_iLevelRaw			: INT;	// LT101 Level Transmitter, 0 - 27648
	g_xFloatSwitchHigh	: BOOL;	// LSHH101 Float Switch, Independent High High
	g_xPumpOverload		: BOOL;	// P101 Overload Relay
	g_xEmergencyStop	: BOOL;	// Emergency Stop Pressed

	g_xV101OpenLimit	: BOOL;	// Inlet Valve V101 Open Limit
	g_xV101ClosedLimit	: BOOL;	// Inlet Valve V101 Closed Limit
	g_xV101Coil			: BOOL;	// Inlet Valve V101 Coil
	g_xV102ClosedLimit	: BOOL;	// Drain Valve V102 Closed Limit
	g_xV102Coil			: BOOL;	// Drain Valve V102 Coil
	g_rP101Speed		: REAL;	// Feed Pump P101 Speed Reference (%)

END_VAR
