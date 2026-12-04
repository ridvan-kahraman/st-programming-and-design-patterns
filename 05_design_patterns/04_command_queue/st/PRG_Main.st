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

	fbQueue			: FB_CommandQueue;	// Command Queue
	stActive		: ST_Command;		// Command Being Executed
	xBusy			: BOOL;				// A Command Is Being Executed
	tonWait			: TON;				// Timer For The Wait Command
	udiExecuted		: UDINT;			// Commands Executed

	xLoadRecipe		: BOOL;				// Queue A Fill Recipe (Rising Edge)
	xStopAll		: BOOL;				// Clear The Queue And Stop
	rtLoadRecipe	: R_TRIG;			// Edge Of Load Recipe
	stCommand		: ST_Command;		// Command To Push
	uiQueued		: UINT;				// Commands Waiting

	xInletValve		: BOOL;				// Inlet Valve Output
	rPumpSpeed		: REAL;				// Pump Speed Output (%)

END_VAR


// 1. Producer: Queue Commands, Here A Small Fill Recipe
rtLoadRecipe(CLK := xLoadRecipe);

IF rtLoadRecipe.Q THEN

	stCommand.eType		:= EN_CommandType.OpenValve;
	stCommand.rParameter	:= 0;
	fbQueue.Push(i_stCommand := stCommand);
	
	stCommand.eType		:= EN_CommandType.StartPump;
	stCommand.rParameter	:= 60;
	fbQueue.Push(i_stCommand := stCommand);
	
	stCommand.eType		:= EN_CommandType.Wait;
	stCommand.rParameter	:= 1;
	fbQueue.Push(i_stCommand := stCommand);
	
	stCommand.eType		:= EN_CommandType.StopPump;
	stCommand.rParameter	:= 0;
	fbQueue.Push(i_stCommand := stCommand);
	
	stCommand.eType		:= EN_CommandType.CloseValve;
	stCommand.rParameter	:= 0;
	fbQueue.Push(i_stCommand := stCommand);
	
END_IF

IF xStopAll THEN

	fbQueue.Clear();
	xBusy		:= FALSE;
	xInletValve	:= FALSE;
	rPumpSpeed	:= 0;

END_IF

// 2. Consumer: Execute One Command At A Time
IF NOT xBusy THEN

	xBusy := fbQueue.Pop(o_stCommand => stActive);

END_IF

tonWait(IN := xBusy AND (stActive.eType = EN_CommandType.Wait), PT := REAL_TO_TIME(stActive.rParameter * 1000));

IF xBusy THEN

	CASE stActive.eType OF

		EN_CommandType.OpenValve:

			xInletValve	:= TRUE;
			xBusy		:= FALSE;

		EN_CommandType.CloseValve:

			xInletValve	:= FALSE;
			xBusy		:= FALSE;

		EN_CommandType.StartPump:

			rPumpSpeed	:= stActive.rParameter;
			xBusy		:= FALSE;

		EN_CommandType.StopPump:

			rPumpSpeed	:= 0;
			xBusy		:= FALSE;

		EN_CommandType.Wait:

			xBusy := NOT tonWait.Q;

	ELSE

		xBusy := FALSE;

	END_CASE

	IF NOT xBusy THEN

		udiExecuted := udiExecuted + 1;

	END_IF

END_IF

uiQueued := fbQueue.Count;
