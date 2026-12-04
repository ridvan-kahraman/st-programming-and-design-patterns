(*******************************************************************************
* Name		: CanAccept
* Project	: ST Programming And Design Patterns
* Brief		: Check If A Delivery Fits Below The High Limit
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Check If A Delivery Fits Below The High Limit

METHOD CanAccept : BOOL

VAR_INPUT

	i_rLitres	: REAL;	// Volume To Be Delivered (l)

END_VAR


// A Method Can Use Properties Of Its Own FB
CanAccept := (i_rLitres > 0) AND (i_rLitres <= FreeVolume);
