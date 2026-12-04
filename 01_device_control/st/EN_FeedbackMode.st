(*******************************************************************************
* Name		: EN_FeedbackMode
* Project	: ST Programming And Design Patterns
* Brief		: Which Limit Switches The Device Has
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Which Limit Switches The Device Has

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE EN_FeedbackMode :
(
	None		:= 0,	// No Limit Switch, Position Assumed After Travel Time
	OpenOnly	:= 1,	// Open Limit Switch Only
	ClosedOnly	:= 2,	// Closed Limit Switch Only
	Both		:= 3	// Open And Closed Limit Switches
);
END_TYPE
