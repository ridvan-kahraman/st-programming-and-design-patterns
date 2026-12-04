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

	fbV101			: FB_Valve;		// Inlet Valve V101
	fbP101			: FB_Pump;		// Feed Pump P101
	fbE101			: FB_Heater;	// Tank Heater E101
	xWaterPresent	: BOOL;			// Heater Covered With Water

	apActuators		: ARRAY[1..3] OF POINTER TO FB_Actuator;	// Every Actuator Seen As The Base Type
	uiIndex			: UINT;			// Loop Index
	uiAccepted		: UINT;			// Actuators That Accepted Activate

	xAllOn			: BOOL;			// Activate All
	xAllOff			: BOOL;			// Deactivate All
	xToggleValve	: BOOL;			// Toggle V101
	rtAllOn			: R_TRIG;		// Edge Of Activate All
	rtAllOff		: R_TRIG;		// Edge Of Deactivate All
	rtToggleValve	: R_TRIG;		// Edge Of Toggle V101

END_VAR


// One List, Three Different FB Types
apActuators[1] := ADR(fbV101);
apActuators[2] := ADR(fbP101);
apActuators[3] := ADR(fbE101);

rtAllOn(CLK := xAllOn);
rtAllOff(CLK := xAllOff);
rtToggleValve(CLK := xToggleValve);

// Same Call For Every Element, Each FB Runs Its Own Activate
IF rtAllOn.Q THEN

	uiAccepted := 0;

	FOR uiIndex := 1 TO 3 DO

		IF apActuators[uiIndex]^.Activate() THEN

			uiAccepted := uiAccepted + 1;

		END_IF

	END_FOR

END_IF

IF rtAllOff.Q THEN

	FOR uiIndex := 1 TO 3 DO

		apActuators[uiIndex]^.Deactivate();

	END_FOR

END_IF

IF rtToggleValve.Q THEN

	fbV101.Toggle();

END_IF

fbV101();
fbP101();
fbE101(i_xWaterPresent := xWaterPresent);
