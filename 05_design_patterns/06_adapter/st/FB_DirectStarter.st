(*******************************************************************************
* Name		: FB_DirectStarter
* Project	: ST Programming And Design Patterns
* Brief		: Fixed Speed Motor With Contactor
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Fixed Speed Motor With Contactor

FUNCTION_BLOCK FB_DirectStarter IMPLEMENTS I_Motor

VAR_INPUT

	i_xFeedback	: BOOL;	// Contactor Auxiliary Contact

END_VAR

VAR_OUTPUT

	o_xContactor	: BOOL;	// Contactor Coil

END_VAR


// Nothing Cyclic: Commands Come Through The Interface
