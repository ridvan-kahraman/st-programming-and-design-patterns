(*******************************************************************************
* Name		: FB_VfdAdapter
* Project	: ST Programming And Design Patterns
* Brief		: Makes The Legacy Drive Look Like An I_Motor
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Makes The Legacy Drive Look Like An I_Motor

FUNCTION_BLOCK FB_VfdAdapter IMPLEMENTS I_Motor

VAR_INPUT

	i_rMaxFrequency	: REAL := 50;	// Frequency At 100 % (Hz)

END_VAR

VAR_OUTPUT

	o_wControlWord		: WORD;	// Control Word Sent To The Drive
	o_iFrequencyTenths	: INT;	// Frequency Setpoint Sent To The Drive (0.1 Hz)

END_VAR

VAR

	l_fbDrive	: FB_LegacyVfd;	// The Wrapped Legacy Block

END_VAR


l_fbDrive(
	i_wControlWord		:= o_wControlWord,
	i_iFrequencyTenths	:= o_iFrequencyTenths);
