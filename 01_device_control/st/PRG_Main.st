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

	fbV101			: FB_TwoPositionDevice;	// Inlet Valve V101
	fbV102			: FB_TwoPositionDevice;	// Drain Valve V102
	fbD103			: FB_TwoPositionDevice;	// Vent Damper D103

	stV101Config	: ST_DeviceConfig := (eFeedback := EN_FeedbackMode.Both, eDrive := EN_DriveMode.SpringReturn, tTravelTime := T#2S);		// V101 Configuration
	stV102Config	: ST_DeviceConfig := (eFeedback := EN_FeedbackMode.ClosedOnly, eDrive := EN_DriveMode.SpringReturn, tTravelTime := T#2S);	// V102 Configuration
	stD103Config	: ST_DeviceConfig := (eFeedback := EN_FeedbackMode.None, eDrive := EN_DriveMode.Bistable, tTravelTime := T#1S);			// D103 Configuration

	xFill			: BOOL;				// Open The Inlet Valve
	xDrain			: BOOL;				// Open The Drain Valve
	xVent			: BOOL;				// Open The Vent Damper
	xReset			: BOOL;				// Reset All Faults

END_VAR


fbV101(
	i_xOpen			:= xFill,
	i_xOpenLimit	:= GVL_Io.g_xV101OpenLimit,
	i_xClosedLimit	:= GVL_Io.g_xV101ClosedLimit,
	i_xReset		:= xReset,
	i_stConfig		:= stV101Config,
	o_xOpenOutput	=> GVL_Io.g_xV101Coil);

fbV102(
	i_xOpen			:= xDrain,
	i_xClosedLimit	:= GVL_Io.g_xV102ClosedLimit,
	i_xReset		:= xReset,
	i_stConfig		:= stV102Config,
	o_xOpenOutput	=> GVL_Io.g_xV102Coil);

fbD103(
	i_xOpen			:= xVent,
	i_xReset		:= xReset,
	i_stConfig		:= stD103Config,
	o_xOpenOutput	=> GVL_Io.g_xD103OpenCoil,
	o_xCloseOutput	=> GVL_Io.g_xD103CloseCoil);
