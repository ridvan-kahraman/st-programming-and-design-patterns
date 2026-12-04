(*******************************************************************************
* Name		: EN_FillStep
* Project	: ST Programming And Design Patterns
* Brief		: Steps Of The Batch Fill Sequence
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Steps Of The Batch Fill Sequence

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_FillStep :
(
	Idle		:= 0,	// Waiting For Start
	CheckReady	:= 10,	// Drain Closed And Tank Empty
	Filling		:= 20,	// Inlet Open Until Batch Level
	Settling	:= 30,	// Wait For The Surface To Calm
	Draining	:= 40,	// Drain Open Until Empty
	Done		:= 50,	// Batch Finished
	Aborted		:= 90	// Stopped By Abort Or Timeout
);
END_TYPE
