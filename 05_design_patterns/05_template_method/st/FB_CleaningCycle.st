(*******************************************************************************
* Name		: FB_CleaningCycle
* Project	: ST Programming And Design Patterns
* Brief		: Fixed Cleaning Order, Steps Filled In By Derived FBs
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Fixed Cleaning Order, Steps Filled In By Derived FBs

FUNCTION_BLOCK ABSTRACT FB_CleaningCycle

VAR_INPUT

	i_xStart	: BOOL;	// Start The Cycle (Rising Edge)

END_VAR

VAR_OUTPUT

	o_eStep		: EN_CleaningStep;	// Active Step
	o_xBusy		: BOOL;				// Cycle Running

END_VAR

VAR

	l_rtStart	: R_TRIG;	// Start Edge

END_VAR


// The Template: The Order Of The Steps Is Fixed Here For Every Cleaning Type
l_rtStart(CLK := i_xStart);

CASE o_eStep OF

	EN_CleaningStep.Idle, EN_CleaningStep.Done:

		IF l_rtStart.Q THEN

			o_eStep := EN_CleaningStep.PreRinse;

		END_IF

	EN_CleaningStep.PreRinse:

		IF THIS^.PreRinse() THEN

			o_eStep := EN_CleaningStep.Wash;

		END_IF

	EN_CleaningStep.Wash:

		IF THIS^.Wash() THEN

			o_eStep := EN_CleaningStep.FinalRinse;

		END_IF

	EN_CleaningStep.FinalRinse:

		IF THIS^.FinalRinse() THEN

			StopAll();
			o_eStep := EN_CleaningStep.Done;

		END_IF

END_CASE

o_xBusy := (o_eStep <> EN_CleaningStep.Idle) AND (o_eStep <> EN_CleaningStep.Done);
