(*******************************************************************************
* Name		: PRG_Main
* Project	: ST Programming And Design Patterns
* Brief		: Main Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Main Program

PROGRAM PRG_Main

VAR

	fbT100			: FB_Tank;		// Storage Tank T100
	rLevel			: REAL := 40;	// Measured Level (%)

	rVolume			: REAL;			// Volume Read Through A Property (l)
	rFreeVolume		: REAL;			// Free Volume Read Through A Property (l)
	udiHighCount	: UDINT;		// High Events Read Through A Property

	rDelivery		: REAL := 400;	// Requested Delivery (l)
	xDeliveryOk		: BOOL;			// Delivery Fits, Result Of A Method Call

	xSetCapacity	: BOOL;			// Write rNewCapacity Through The Property
	rNewCapacity	: REAL := 2000;	// New Capacity (l)
	xResetStats		: BOOL;			// Call The ResetStatistics Method

END_VAR


// Property Write: Looks Like An Assignment, Runs The Set Accessor
IF xSetCapacity THEN

	fbT100.Capacity := rNewCapacity;

END_IF

IF xResetStats THEN

	fbT100.ResetStatistics();

END_IF

fbT100(i_rLevel := rLevel);

// Property Reads And A Method Call With A Return Value
rVolume			:= fbT100.Volume;
rFreeVolume		:= fbT100.FreeVolume;
udiHighCount	:= fbT100.HighCount;
xDeliveryOk		:= fbT100.CanAccept(i_rLitres := rDelivery);
