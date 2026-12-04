(*******************************************************************************
* Name		: FN_CountRunning
* Project	: ST Programming And Design Patterns
* Brief		: Count Running Devices Through The Interface
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Count Running Devices Through The Interface

FUNCTION FN_CountRunning : UINT

VAR_IN_OUT

	io_aiDevices	: ARRAY[*] OF I_Device;	// Devices To Check

END_VAR

VAR

	l_diIndex		: DINT;					// Loop Index

END_VAR


FN_CountRunning := 0;

// The Function Knows Only The Interface, Not The FB Types
FOR l_diIndex := LOWER_BOUND(io_aiDevices, 1) TO UPPER_BOUND(io_aiDevices, 1) DO

	IF io_aiDevices[l_diIndex] <> 0 THEN

		IF io_aiDevices[l_diIndex].IsRunning THEN

			FN_CountRunning := FN_CountRunning + 1;

		END_IF

	END_IF

END_FOR
