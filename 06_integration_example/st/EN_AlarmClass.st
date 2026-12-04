(*******************************************************************************
* Name		: EN_AlarmClass
* Project	: ST Programming And Design Patterns
* Brief		: Alarm Priority Class
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Alarm Priority Class

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_AlarmClass :
(
	Info	:= 0,	// Message Only
	Warning	:= 1,	// Operator Should React
	Fault	:= 2	// Process Stopped
);
END_TYPE
