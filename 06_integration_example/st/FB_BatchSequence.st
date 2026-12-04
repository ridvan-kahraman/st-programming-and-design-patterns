(*******************************************************************************
* Name		: FB_BatchSequence
* Project	: ST Programming And Design Patterns
* Brief		: Batch Sequence That Commands Devices And Reacts To Alarms
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Batch Sequence That Commands Devices And Reacts To Alarms

FUNCTION_BLOCK FB_BatchSequence

VAR_INPUT

	i_xStart		: BOOL;				// Start A Batch (Rising Edge)
	i_xFaultActive	: BOOL;				// A Fault Alarm Is Active
	i_rLevel		: REAL;				// Tank Level (%)
	i_rBatchLevel	: REAL := 70;		// Level To Fill To (%)
	i_xInletOpen	: BOOL;				// V101 Confirmed Open
	i_xInletClosed	: BOOL;				// V101 Confirmed Closed
	i_xPumpStopped	: BOOL;				// P101 Speed Ramp Reached Zero

END_VAR

VAR_OUTPUT

	o_eStep			: EN_BatchStep;	// Active Step
	o_xOpenInlet	: BOOL;			// Command To V101
	o_xOpenDrain	: BOOL;			// Command To V102
	o_xRunPump		: BOOL;			// Command To P101
	o_udiBatches	: UDINT;		// Finished Batches

END_VAR

VAR

	l_rtStart	: R_TRIG;	// Start Edge

END_VAR


l_rtStart(CLK := i_xStart);

// A Fault Alarm Stops Every Running Step
IF i_xFaultActive AND (o_eStep <> EN_BatchStep.Idle) AND (o_eStep <> EN_BatchStep.Done) THEN

	o_eStep := EN_BatchStep.Stopped;

END_IF

CASE o_eStep OF

	EN_BatchStep.Idle, EN_BatchStep.Done:

		IF l_rtStart.Q AND NOT i_xFaultActive THEN

			o_eStep := EN_BatchStep.OpenInlet;

		END_IF

	EN_BatchStep.OpenInlet:

		IF i_xInletOpen THEN

			o_eStep := EN_BatchStep.Filling;

		END_IF

	EN_BatchStep.Filling:

		IF i_rLevel >= i_rBatchLevel THEN

			o_eStep := EN_BatchStep.CloseInlet;

		END_IF

	EN_BatchStep.CloseInlet:

		IF i_xPumpStopped AND i_xInletClosed THEN

			o_eStep := EN_BatchStep.Draining;

		END_IF

	EN_BatchStep.Draining:

		IF i_rLevel < 1 THEN

			o_udiBatches	:= o_udiBatches + 1;
			o_eStep			:= EN_BatchStep.Done;

		END_IF

	EN_BatchStep.Stopped:

		IF NOT i_xFaultActive AND l_rtStart.Q THEN

			o_eStep := EN_BatchStep.Idle;

		END_IF

END_CASE

// Commands Depend Only On The Step
o_xOpenInlet	:= (o_eStep = EN_BatchStep.OpenInlet) OR (o_eStep = EN_BatchStep.Filling);
o_xRunPump		:= o_eStep = EN_BatchStep.Filling;
o_xOpenDrain	:= o_eStep = EN_BatchStep.Draining;
