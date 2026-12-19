(* ============================================================
   Project : Day 3 Counter
   POU     : MAIN (Day 3 Counter/Day 3 Counter/Day 3/POUs/MAIN.TcPOU)
   Author  : Md. Nayeem Biswas
   ============================================================ *)

(* === DECLARATION === *)
PROGRAM MAIN
VAR
    bStartButton    : BOOL := FALSE;
    bStopButton     : BOOL := FALSE;
    bSystemRunning  : BOOL := FALSE;
    bBatchComplete  : BOOL := FALSE;
    bResetCounter   : BOOL := FALSE;
    
    fbTimer         : TON;
    fbRunDuration   : TIME := T#4S;
    
    fbCounter       : CTU;
    nTargetedBatch  : UINT := 4;
    nCurrentCycle   : UINT := 0;
END_VAR

(* === STRUCTURED TEXT === *)
IF bStartButton AND NOT bStopButton THEN
    bSystemRunning := TRUE;
    bResetCounter := FALSE;
ELSIF bStopButton THEN
    bSystemRunning := FALSE;
    bResetCounter := TRUE;
END_IF

fbTimer(IN := bSystemRunning AND NOT fbTimer.Q, PT := fbRunDuration);

fbCounter(
    CU := fbTimer.Q,
    Reset := bResetCounter,
    PV := nTargetedBatch,
    Q => bBatchComplete,
    CV => nCurrentCycle
);

IF bBatchComplete THEN
    bSystemRunning := FALSE;
END_IF
