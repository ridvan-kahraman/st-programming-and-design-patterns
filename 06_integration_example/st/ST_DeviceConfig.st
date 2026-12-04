(*******************************************************************************
* Name		: ST_DeviceConfig
* Project	: ST Programming And Design Patterns
* Brief		: Two Position Device Configuration
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Two Position Device Configuration

TYPE ST_DeviceConfig :
STRUCT

	eFeedback	: EN_FeedbackMode := EN_FeedbackMode.Both;	// Installed Limit Switches
	eDrive		: EN_DriveMode := EN_DriveMode.SpringReturn;	// Drive Type
	tTravelTime	: TIME := T#3S;									// Max Travel Time (Also Assumed Travel Time Without Feedback)

END_STRUCT
END_TYPE
