(*******************************************************************************
* Name		: Get
* Project	: ST Programming And Design Patterns
* Brief		: Read Volume Left Below The High Limit In Litres
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Read Volume Left Below The High Limit In Litres

VAR
	
END_VAR


FreeVolume := MAX(0.0, l_rCapacity * (l_rHighLimit - i_rLevel) / 100.0);
