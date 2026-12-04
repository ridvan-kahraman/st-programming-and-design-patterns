(*******************************************************************************
* Name		: Toggle
* Project	: ST Programming And Design Patterns
* Brief		: Switch The State, Same Code For Every Actuator
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Switch The State, Same Code For Every Actuator

METHOD Toggle


// Late Binding: THIS^ Calls The Activate Or Deactivate Of The Real FB
IF o_xActive THEN

	THIS^.Deactivate();

ELSE

	THIS^.Activate();

END_IF
