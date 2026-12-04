(*******************************************************************************
* Name		: FB_TwoPositionDevice
* Project	: ST Programming And Design Patterns
* Brief		: Valve Or Damper With Optional Limit Switches
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Valve Or Damper With Optional Limit Switches

FUNCTION_BLOCK FB_TwoPositionDevice

VAR_INPUT

	i_xOpen			: BOOL;				// TRUE = Open Request, FALSE = Close Request
	i_xOpenLimit	: BOOL;				// Open Limit Switch
	i_xClosedLimit	: BOOL;				// Closed Limit Switch
	i_xReset		: BOOL;				// Fault Reset
	i_stConfig		: ST_DeviceConfig;	// Configuration

END_VAR

VAR_OUTPUT

	o_xOpenOutput	: BOOL;				// Open Coil
	o_xCloseOutput	: BOOL;				// Close Coil (Bistable Drive Only)
	o_eState		: EN_DeviceState;	// Device State
	o_eFault		: EN_DeviceFault;	// Active Fault
	o_xIsOpen		: BOOL;				// Device Open
	o_xIsClosed		: BOOL;				// Device Closed

END_VAR

VAR

	l_xAtOpen		: BOOL;				// Open Position Confirmed
	l_xAtClosed		: BOOL;				// Closed Position Confirmed
	l_tonTravel		: TON;				// Travel Supervision
	l_eLastState	: EN_DeviceState;	// State Of The Previous Cycle

END_VAR


// 1. Position: Limit Switches Where Installed, Travel Time Where Not
l_tonTravel(
	IN := (o_eState = EN_DeviceState.Opening) OR (o_eState = EN_DeviceState.Closing),
	PT := i_stConfig.tTravelTime);

CASE i_stConfig.eFeedback OF

	EN_FeedbackMode.Both:

		l_xAtOpen	:= i_xOpenLimit AND NOT i_xClosedLimit;
		l_xAtClosed	:= i_xClosedLimit AND NOT i_xOpenLimit;

	EN_FeedbackMode.OpenOnly:

		l_xAtOpen	:= i_xOpenLimit;
		l_xAtClosed	:= NOT i_xOpenLimit AND ((o_eState = EN_DeviceState.Closed) OR (o_eState = EN_DeviceState.Closing AND l_tonTravel.Q));

	EN_FeedbackMode.ClosedOnly:

		l_xAtClosed	:= i_xClosedLimit;
		l_xAtOpen	:= NOT i_xClosedLimit AND ((o_eState = EN_DeviceState.Open) OR (o_eState = EN_DeviceState.Opening AND l_tonTravel.Q));

	ELSE

		l_xAtOpen	:= (o_eState = EN_DeviceState.Open) OR (o_eState = EN_DeviceState.Opening AND l_tonTravel.Q);
		l_xAtClosed	:= (o_eState = EN_DeviceState.Closed) OR (o_eState = EN_DeviceState.Closing AND l_tonTravel.Q);

END_CASE

// 2. State Machine
l_eLastState := o_eState;

CASE o_eState OF

	EN_DeviceState.Unknown, EN_DeviceState.Closed, EN_DeviceState.Open:

		IF i_xOpen AND NOT (o_eState = EN_DeviceState.Open) THEN

			o_eState := EN_DeviceState.Opening;

		ELSIF NOT i_xOpen AND NOT (o_eState = EN_DeviceState.Closed) THEN

			o_eState := EN_DeviceState.Closing;

		ELSIF (o_eState = EN_DeviceState.Open AND NOT l_xAtOpen) OR (o_eState = EN_DeviceState.Closed AND NOT l_xAtClosed) THEN

			o_eFault := EN_DeviceFault.PositionLost;
			o_eState := EN_DeviceState.Fault;

		END_IF

	EN_DeviceState.Opening:

		IF NOT i_xOpen THEN

			o_eState := EN_DeviceState.Closing;

		ELSIF l_xAtOpen THEN

			o_eState := EN_DeviceState.Open;

		ELSIF l_tonTravel.Q THEN

			o_eFault := EN_DeviceFault.OpenTimeout;
			o_eState := EN_DeviceState.Fault;

		END_IF

	EN_DeviceState.Closing:

		IF i_xOpen THEN

			o_eState := EN_DeviceState.Opening;

		ELSIF l_xAtClosed THEN

			o_eState := EN_DeviceState.Closed;

		ELSIF l_tonTravel.Q THEN

			o_eFault := EN_DeviceFault.CloseTimeout;
			o_eState := EN_DeviceState.Fault;

		END_IF

	EN_DeviceState.Fault:

		IF i_xReset THEN

			o_eFault := EN_DeviceFault.None;
			o_eState := EN_DeviceState.Unknown;

		END_IF

END_CASE

// Both Limit Switches At Once Is Always A Fault
IF i_stConfig.eFeedback = EN_FeedbackMode.Both AND i_xOpenLimit AND i_xClosedLimit THEN

	o_eFault := EN_DeviceFault.BothLimits;
	o_eState := EN_DeviceState.Fault;

END_IF

// 3. Outputs
IF i_stConfig.eDrive = EN_DriveMode.SpringReturn THEN

	o_xOpenOutput	:= (o_eState = EN_DeviceState.Opening) OR (o_eState = EN_DeviceState.Open);
	o_xCloseOutput	:= FALSE;

ELSE

	o_xOpenOutput	:= o_eState = EN_DeviceState.Opening;
	o_xCloseOutput	:= o_eState = EN_DeviceState.Closing;

END_IF

o_xIsOpen	:= o_eState = EN_DeviceState.Open;
o_xIsClosed	:= o_eState = EN_DeviceState.Closed;
