(*******************************************************************************
* Name		: EN_CleaningStep
* Project	: ST Programming And Design Patterns
* Brief		: Steps Of A Cleaning Cycle
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Steps Of A Cleaning Cycle

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_CleaningStep :
(
	Idle		:= 0,	// Waiting For Start
	PreRinse	:= 1,	// Water Rinse
	Wash		:= 2,	// Detergent Wash
	FinalRinse	:= 3,	// Clean Water Rinse
	Done		:= 4	// Cycle Finished
);
END_TYPE
