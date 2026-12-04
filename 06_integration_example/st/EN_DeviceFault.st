(*******************************************************************************
* Name		: EN_DeviceFault
* Project	: ST Programming And Design Patterns
* Brief		: Two Position Device Fault
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Two Position Device Fault

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_DeviceFault :
(
	None			:= 0,	// No Fault
	OpenTimeout		:= 1,	// Open Position Not Reached In Time
	CloseTimeout	:= 2,	// Closed Position Not Reached In Time
	BothLimits		:= 3,	// Both Limit Switches Active
	PositionLost	:= 4	// Left The End Position Without A Command
);
END_TYPE
