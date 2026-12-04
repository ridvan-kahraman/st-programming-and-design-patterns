(*******************************************************************************
* Name		: EN_CommandType
* Project	: ST Programming And Design Patterns
* Brief		: Commands The Station Can Execute
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Commands The Station Can Execute

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_CommandType :
(
	None		:= 0,	// Empty Entry
	OpenValve	:= 1,	// Open The Inlet Valve
	CloseValve	:= 2,	// Close The Inlet Valve
	StartPump	:= 3,	// Start The Pump At rParameter Percent
	StopPump	:= 4,	// Stop The Pump
	Wait		:= 5	// Wait rParameter Seconds
);
END_TYPE
