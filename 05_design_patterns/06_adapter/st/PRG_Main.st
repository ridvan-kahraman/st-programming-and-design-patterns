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

	fbFeedPump		: FB_VfdAdapter;	// Feed Pump P101 On The Legacy Drive
	fbMixer			: FB_DirectStarter;	// Mixer M101 With Contactor
	aiMotors		: ARRAY[1..2] OF I_Motor;	// Both Motors Seen Through One Interface
	uiIndex			: UINT;				// Loop Index
	uiRunning		: UINT;				// Motors Running

	xRun			: BOOL;				// Run All Motors
	rSpeed			: REAL := 75;		// Speed Request (%)

END_VAR


aiMotors[1] := fbFeedPump;
aiMotors[2] := fbMixer;

// Station Code Uses Only I_Motor, The Adapter Hides The Control Word
uiRunning := 0;

FOR uiIndex := 1 TO 2 DO

	aiMotors[uiIndex].SetSpeed(i_rPercent := rSpeed);

	IF xRun THEN

		aiMotors[uiIndex].Start();

	ELSE

		aiMotors[uiIndex].Stop();

	END_IF

	IF aiMotors[uiIndex].IsRunning THEN

		uiRunning := uiRunning + 1;

	END_IF

END_FOR

fbFeedPump();
fbMixer(i_xFeedback := fbMixer.o_xContactor);
