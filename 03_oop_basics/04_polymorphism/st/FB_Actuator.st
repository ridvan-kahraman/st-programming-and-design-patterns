(*******************************************************************************
* Name		: FB_Actuator
* Project	: ST Programming And Design Patterns
* Brief		: Abstract Actuator Base
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Abstract Actuator Base

FUNCTION_BLOCK ABSTRACT FB_Actuator

VAR_OUTPUT

	o_xActive		: BOOL;		// Actuator Is Active
	o_udiCommands	: UDINT;	// Number Of Activate Commands

END_VAR


// Nothing Cyclic: The Behaviour Lives In The Methods
