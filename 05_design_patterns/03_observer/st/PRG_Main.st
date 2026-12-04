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

	fbPublisher		: FB_AlarmPublisher;	// Alarm Source
	fbHorn			: FB_HornObserver;		// Horn
	fbEventLog		: FB_EventLogObserver;	// Event Log

	axAlarms		: ARRAY[1..8] OF BOOL;	// Alarm Conditions
	xInitDone		: BOOL;					// Observers Registered
	xLogEnabled		: BOOL := TRUE;			// Event Log Subscribed
	xLogSubscribed	: BOOL;					// Event Log Registration State

END_VAR


// Register Once At Start
IF NOT xInitDone THEN

	fbPublisher.Subscribe(i_iObserver := fbHorn);
	xInitDone := TRUE;

END_IF

// Observers Can Join Or Leave At Runtime
IF xLogEnabled AND NOT xLogSubscribed THEN

	xLogSubscribed := fbPublisher.Subscribe(i_iObserver := fbEventLog);

ELSIF NOT xLogEnabled AND xLogSubscribed THEN

	fbPublisher.Unsubscribe(i_iObserver := fbEventLog);
	xLogSubscribed := FALSE;

END_IF

fbPublisher(i_axAlarms := axAlarms);
