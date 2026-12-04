(*******************************************************************************
* Name		: Unsubscribe
* Project	: ST Programming And Design Patterns
* Brief		: Remove An Observer From The List
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Remove An Observer From The List

METHOD Unsubscribe

VAR_INPUT

	i_iObserver	: I_AlarmObserver;	// Observer To Remove

END_VAR

VAR

	l_uiIndex	: UINT;	// Loop Index

END_VAR


FOR l_uiIndex := 1 TO o_uiSubscribers DO

	IF l_aiObservers[l_uiIndex] = i_iObserver THEN

		// Move The Last Entry Into The Free Place
		l_aiObservers[l_uiIndex]		:= l_aiObservers[o_uiSubscribers];
		l_aiObservers[o_uiSubscribers]	:= 0;
		o_uiSubscribers					:= o_uiSubscribers - 1;
		RETURN;

	END_IF

END_FOR
