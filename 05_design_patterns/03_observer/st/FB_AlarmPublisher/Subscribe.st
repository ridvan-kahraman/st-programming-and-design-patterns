(*******************************************************************************
* Name		: Subscribe
* Project	: ST Programming And Design Patterns
* Brief		: Register An Observer, FALSE If The List Is Full
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Register An Observer, FALSE If The List Is Full

METHOD Subscribe : BOOL

VAR_INPUT

	i_iObserver	: I_AlarmObserver;	// Observer To Register

END_VAR

VAR

	l_uiIndex	: UINT;	// Loop Index

END_VAR


Subscribe := FALSE;

IF i_iObserver = 0 THEN

	RETURN;

END_IF

// Registering Twice Is Ignored
FOR l_uiIndex := 1 TO o_uiSubscribers DO

	IF l_aiObservers[l_uiIndex] = i_iObserver THEN

		Subscribe := TRUE;
		RETURN;

	END_IF

END_FOR

IF o_uiSubscribers < 4 THEN

	o_uiSubscribers					:= o_uiSubscribers + 1;
	l_aiObservers[o_uiSubscribers]	:= i_iObserver;
	Subscribe						:= TRUE;

END_IF
