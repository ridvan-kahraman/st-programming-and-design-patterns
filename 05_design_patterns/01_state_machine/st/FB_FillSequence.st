(*******************************************************************************
* Name		: FB_FillSequence
* Project	: ST Programming And Design Patterns
* Brief		: Batch Fill Sequence As A CASE State Machine
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Batch Fill Sequence As A CASE State Machine

FUNCTION_BLOCK FB_FillSequence

VAR_INPUT

	i_xStart		: BOOL;				// Start A Batch (Rising Edge)
	i_xAbort		: BOOL;				// Abort The Batch
	i_rLevel		: REAL;				// Tank Level (%)
	i_rBatchLevel	: REAL := 60;		// Level To Fill To (%)
	i_tSettleTime	: TIME := T#1S;		// Settling Time
	i_tStepTimeout	: TIME := T#10S;	// Max Time For Filling Or Draining

END_VAR

VAR_OUTPUT

	o_eStep			: EN_FillStep;	// Active Step
	o_xInletValve	: BOOL;			// Inlet Valve Open
	o_xDrainValve	: BOOL;			// Drain Valve Open
	o_udiBatches	: UDINT;		// Finished Batches

END_VAR

VAR

	l_rtStart		: R_TRIG;		// Start Edge
	l_tonStep		: TON;			// Time In The Active Step
	l_eLastStep		: EN_FillStep;	// Step Of The Previous Cycle
	l_xStepEntry	: BOOL;			// First Cycle Of A Step
	l_xPreDrain		: BOOL;			// Draining Leftovers Before Filling

END_VAR


l_rtStart(CLK := i_xStart);

// Step Entry Flag And Step Timer Restart On Every Step Change
l_xStepEntry	:= o_eStep <> l_eLastStep;
l_eLastStep		:= o_eStep;
l_tonStep(IN := NOT l_xStepEntry, PT := i_tStepTimeout);

// Abort Works From Every Running Step
IF i_xAbort AND (o_eStep <> EN_FillStep.Idle) AND (o_eStep <> EN_FillStep.Done) THEN

	o_eStep := EN_FillStep.Aborted;

END_IF

CASE o_eStep OF

	EN_FillStep.Idle, EN_FillStep.Done:

		IF l_rtStart.Q THEN

			o_eStep := EN_FillStep.CheckReady;

		END_IF

	EN_FillStep.CheckReady:

		IF i_rLevel < 2 THEN

			o_eStep := EN_FillStep.Filling;

		ELSE

			// Leftover From A Previous Batch: Drain First
			l_xPreDrain	:= TRUE;
			o_eStep		:= EN_FillStep.Draining;

		END_IF

	EN_FillStep.Filling:

		IF i_rLevel >= i_rBatchLevel THEN

			o_eStep := EN_FillStep.Settling;

		ELSIF l_tonStep.Q THEN

			o_eStep := EN_FillStep.Aborted;

		END_IF

	EN_FillStep.Settling:

		IF l_tonStep.ET >= i_tSettleTime THEN

			o_eStep := EN_FillStep.Draining;

		END_IF

	EN_FillStep.Draining:

		IF i_rLevel < 2 THEN

			// Draining Before Filling Returns To Filling, Otherwise The Batch Is Done
			IF o_udiBatches = 0 AND NOT l_xStepEntry AND (l_tonStep.ET < T#0S) THEN

				o_eStep := EN_FillStep.Filling;

			ELSE

				o_udiBatches	:= o_udiBatches + 1;
				o_eStep			:= EN_FillStep.Done;

			END_IF

		ELSIF l_tonStep.Q THEN

			o_eStep := EN_FillStep.Aborted;

		END_IF

	EN_FillStep.Aborted:

		IF NOT i_xAbort AND l_rtStart.Q THEN

			o_eStep := EN_FillStep.Idle;

		END_IF

END_CASE

// Outputs Depend Only On The Step
o_xInletValve := o_eStep = EN_FillStep.Filling;
o_xDrainValve := o_eStep = EN_FillStep.Draining;
