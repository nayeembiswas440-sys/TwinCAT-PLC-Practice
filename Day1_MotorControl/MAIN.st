(* ============================================================
   Project : Day1_MotorControl
   POU     : MAIN (Day1_MotorControl/Day1_MotorControl/PLC_Day1/POUs/MAIN.TcPOU)
   Author  : Md. Nayeem Biswas
   ============================================================ *)

(* === DECLARATION === *)
PROGRAM MAIN
VAR
	bStartButton : BOOL := FALSE;
	bStopButton : BOOL := FALSE;
	bMotorRunning : BOOL := FALSE;
END_VAR

(* === STRUCTURED TEXT === *)
IF bStartButton AND NOT bStopButton THEN
	bMotorRunning := TRUE;
	ELSIF bStopButton THEN
		bMotorRunning := FALSE;
END_IF;
