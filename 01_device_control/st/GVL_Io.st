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

	g_xV101OpenLimit	: BOOL;	// Inlet Valve V101 Open Limit
	g_xV101ClosedLimit	: BOOL;	// Inlet Valve V101 Closed Limit
	g_xV101Coil			: BOOL;	// Inlet Valve V101 Coil

	g_xV102ClosedLimit	: BOOL;	// Drain Valve V102 Closed Limit
	g_xV102Coil			: BOOL;	// Drain Valve V102 Coil

	g_xD103OpenCoil		: BOOL;	// Vent Damper D103 Open Coil
	g_xD103CloseCoil	: BOOL;	// Vent Damper D103 Close Coil

END_VAR
