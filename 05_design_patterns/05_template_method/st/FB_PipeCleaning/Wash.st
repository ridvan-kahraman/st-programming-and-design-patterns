(*******************************************************************************
* Name		: Wash
* Project	: ST Programming And Design Patterns
* Brief		: Circulate Hot Detergent: Heat Up, Then Hold 2 s
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Circulate Hot Detergent: Heat Up, Then Hold 2 s

METHOD Wash : BOOL


o_xCirculationPump	:= TRUE;
o_xHeater			:= i_rTemperature < i_rWashTemp;

// Hold Time Counts While Within 5 Degrees C Of The Wash Temperature
l_tonStep(IN := i_rTemperature >= i_rWashTemp - 5, PT := T#2S);
Wash := l_tonStep.Q;

IF Wash THEN

	o_xHeater := FALSE;
	l_tonStep(IN := FALSE);

END_IF
