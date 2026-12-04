(*******************************************************************************
* Name		: FN_ScaleAnalog
* Project	: ST Programming And Design Patterns
* Brief		: Raw Analog Value To Engineering Units With Clamp
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Raw Analog Value To Engineering Units With Clamp

FUNCTION FN_ScaleAnalog : REAL

VAR_INPUT

	i_iRaw		: INT;			// Raw Value From The Input Card
	i_iRawMin	: INT := 0;		// Raw Value At Range Low
	i_iRawMax	: INT := 27648;	// Raw Value At Range High
	i_rEuMin	: REAL;			// Engineering Value At Range Low
	i_rEuMax	: REAL := 100;	// Engineering Value At Range High

END_VAR

VAR_OUTPUT

	o_xUnderRange	: BOOL;	// Raw Value Below Range Low
	o_xOverRange	: BOOL;	// Raw Value Above Range High

END_VAR

VAR

	l_iClamped	: INT;	// Raw Value Limited To The Range

END_VAR


// A Wrong Range Would Divide By Zero
IF i_iRawMax <= i_iRawMin THEN

	FN_ScaleAnalog := i_rEuMin;
	RETURN;

END_IF

o_xUnderRange	:= i_iRaw < i_iRawMin;
o_xOverRange	:= i_iRaw > i_iRawMax;
l_iClamped		:= LIMIT(i_iRawMin, i_iRaw, i_iRawMax);

FN_ScaleAnalog := i_rEuMin + (INT_TO_REAL(l_iClamped - i_iRawMin) * (i_rEuMax - i_rEuMin) / INT_TO_REAL(i_iRawMax - i_iRawMin));
