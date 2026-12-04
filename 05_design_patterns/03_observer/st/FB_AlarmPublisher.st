(*******************************************************************************
* Name		: FB_AlarmPublisher
* Project	: ST Programming And Design Patterns
* Brief		: Detects Alarm Changes And Notifies Every Subscriber
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Detects Alarm Changes And Notifies Every Subscriber

FUNCTION_BLOCK FB_AlarmPublisher

VAR_INPUT

	i_axAlarms	: ARRAY[1..8] OF BOOL;	// Alarm Conditions

END_VAR

VAR_OUTPUT

	o_uiSubscribers	: UINT;	// Registered Observers

END_VAR

VAR

	l_aiObservers	: ARRAY[1..4] OF I_AlarmObserver;	// Registered Observers
	l_axLast		: ARRAY[1..8] OF BOOL;				// Conditions Of The Previous Cycle
	l_uiAlarm		: UINT;								// Alarm Loop Index
	l_uiObserver	: UINT;								// Observer Loop Index

END_VAR


FOR l_uiAlarm := 1 TO 8 DO

	IF i_axAlarms[l_uiAlarm] <> l_axLast[l_uiAlarm] THEN

		// The Publisher Only Knows The Interface, Not Who Listens
		FOR l_uiObserver := 1 TO o_uiSubscribers DO

			l_aiObservers[l_uiObserver].OnAlarm(i_uiAlarm := l_uiAlarm, i_xActive := i_axAlarms[l_uiAlarm]);

		END_FOR

		l_axLast[l_uiAlarm] := i_axAlarms[l_uiAlarm];

	END_IF

END_FOR
