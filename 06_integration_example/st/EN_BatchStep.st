(*******************************************************************************
* Name		: EN_BatchStep
* Project	: ST Programming And Design Patterns
* Brief		: Steps Of The Station Batch
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Steps Of The Station Batch

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_BatchStep :
(
	Idle		:= 0,	// Waiting For Start
	OpenInlet	:= 10,	// Open V101, Wait For Open Feedback
	Filling		:= 20,	// Pump Ramps Up Until Batch Level
	CloseInlet	:= 30,	// Pump Ramps Down, V101 Closes
	Draining	:= 40,	// V102 Open Until Empty
	Done		:= 50,	// Batch Finished
	Stopped		:= 90	// Stopped By A Fault Alarm
);
END_TYPE
