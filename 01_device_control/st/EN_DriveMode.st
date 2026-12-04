(*******************************************************************************
* Name		: EN_DriveMode
* Project	: ST Programming And Design Patterns
* Brief		: How The Device Is Driven
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// How The Device Is Driven

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_DriveMode :
(
	SpringReturn	:= 0,	// One Output, Spring Closes The Device
	Bistable		:= 1	// Open And Close Outputs, Pulsed During Travel
);
END_TYPE
