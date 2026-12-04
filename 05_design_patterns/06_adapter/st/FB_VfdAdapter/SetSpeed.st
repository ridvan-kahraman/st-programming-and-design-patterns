(*******************************************************************************
* Name		: SetSpeed
* Project	: ST Programming And Design Patterns
* Brief		: Translate Percent To Tenths Of A Hertz
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 IGNI Code
*******************************************************************************)

/// Translate Percent To Tenths Of A Hertz

METHOD SetSpeed

VAR_INPUT

	i_rPercent	: REAL;	// Speed (0 - 100 %)

END_VAR


o_iFrequencyTenths := REAL_TO_INT(LIMIT(0.0, i_rPercent, 100.0) * i_rMaxFrequency / 10.0);
