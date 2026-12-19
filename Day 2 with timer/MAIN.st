(* ============================================================
   Project : Day 2 with timer
   POU     : MAIN (Day 2 with timer/Day 2 with timer/Untitled1/POUs/MAIN.TcPOU)
   Author  : Md. Nayeem Biswas
   ============================================================ *)

(* === DECLARATION === *)
PROGRAM MAIN
VAR
	bStartButton : BOOL := FALSE;
	bStopButton : BOOL := FALSE;
	bSystemRunning : BOOL := FALSE;
	bMotorRunning : BOOL := FALSE;
	
	fbStartTimer : TON;
	tStartUpDelay : TIME := T#5S;
END_VAR

(* === STRUCTURED TEXT === *)
IF bStartButton AND NOT bStopButton THEN
	bSystemRunning := TRUE;
	ELSIF bStopButton THEN
		bSYstemRunning := FALSE;
		bMotorRunning := FALSE;
END_IF;

fbStartTimer (
	IN := bSystemRunning,
	PT := tStartUpDelay
	);
	
IF fbStartTimer.Q THEN
	bMotorRunning := TRUE;
END_IF;
