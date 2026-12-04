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

	fbConveyor		: FB_Conveyor;		// Conveyor C301
	fbMixer			: FB_Mixer;			// Mixer M301
	fbDosing		: FB_DosingPump;	// Dosing Pump P302
	xDoorClosed		: BOOL;				// Mixer Guard Door Closed

	aiDevices		: ARRAY[1..3] OF I_Device;	// Station Devices Seen Through The Interface
	uiIndex			: UINT;				// Loop Index
	uiRunning		: UINT;				// Devices Running
	uiRefused		: UINT;				// Devices That Refused To Start

	xStartAll		: BOOL;				// Start All Devices
	xStopAll		: BOOL;				// Stop All Devices
	rtStartAll		: R_TRIG;			// Edge Of Start All
	rtStopAll		: R_TRIG;			// Edge Of Stop All

END_VAR


// An FB Instance Converts To Its Interface By Plain Assignment
aiDevices[1] := fbConveyor;
aiDevices[2] := fbMixer;
aiDevices[3] := fbDosing;

rtStartAll(CLK := xStartAll);
rtStopAll(CLK := xStopAll);

IF rtStartAll.Q THEN

	uiRefused := 0;

	FOR uiIndex := 1 TO 3 DO

		IF NOT aiDevices[uiIndex].Start() THEN

			uiRefused := uiRefused + 1;

		END_IF

	END_FOR

END_IF

IF rtStopAll.Q THEN

	FOR uiIndex := 1 TO 3 DO

		aiDevices[uiIndex].Stop();

	END_FOR

END_IF

fbConveyor();
fbMixer(i_xDoorClosed := xDoorClosed);
fbDosing();

uiRunning := FN_CountRunning(io_aiDevices := aiDevices);
