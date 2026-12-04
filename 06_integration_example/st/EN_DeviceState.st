(*******************************************************************************
* Name		: EN_DeviceState
* Project	: ST Programming And Design Patterns
* Brief		: Two Position Device State
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Two Position Device State

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_DeviceState :
(
	Unknown	:= 0,	// After Power Up, Before The First Command
	Closed	:= 1,	// Closed
	Opening	:= 2,	// Travelling To Open
	Open	:= 3,	// Open
	Closing	:= 4,	// Travelling To Closed
	Fault	:= 9	// Stopped By A Fault, Needs Reset
);
END_TYPE
