(*******************************************************************************
* Name		: FB_LegacyVfd
* Project	: ST Programming And Design Patterns
* Brief		: Existing Drive Block With A Control Word Interface
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Existing Drive Block With A Control Word Interface

FUNCTION_BLOCK FB_LegacyVfd

VAR_INPUT

	i_wControlWord		: WORD;	// Bit 0 = Run, Bit 1 = Reverse, Bit 7 = Fault Reset
	i_iFrequencyTenths	: INT;	// Frequency Setpoint (0.1 Hz)

END_VAR

VAR_OUTPUT

	o_wStatusWord		: WORD;	// Bit 0 = Ready, Bit 1 = Running, Bit 3 = Fault
	o_iActualTenths		: INT;	// Actual Frequency (0.1 Hz)

END_VAR


// Stand In For A Real Drive: Running Follows The Run Bit
o_wStatusWord.0 := TRUE;
o_wStatusWord.1 := i_wControlWord.0;

IF i_wControlWord.0 THEN

	o_iActualTenths := LIMIT(0, i_iFrequencyTenths, 500);

ELSE

	o_iActualTenths := 0;

END_IF
