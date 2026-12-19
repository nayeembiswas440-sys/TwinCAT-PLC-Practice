# Day 3 Counter

- **Platform:** Beckhoff TwinCAT 3 (IEC 61131-3 Structured Text)
- **Target Module / Concept:** TwinCAT 3 Structured Text & Commissioning Practice
- **Readable ST Source:** [MAIN.st](./MAIN.st)
- **TwinCAT POU File:** `Day 3 Counter/Day 3 Counter/Day 3/POUs/MAIN.TcPOU`

## IEC 61131-3 I/O & Variable Table

| Variable Name | Scope | IEC Type | Role / Description |
|---|---|---|---|
| `bStartButton` | `VAR` | `BOOL` | Start button input (default: FALSE) |
| `bStopButton` | `VAR` | `BOOL` | Stop button input (default: FALSE) |
| `bSystemRunning` | `VAR` | `BOOL` | System running status flag (default: FALSE) |
| `bBatchComplete` | `VAR` | `BOOL` | Batch complete status flag (default: FALSE) |
| `bResetCounter` | `VAR` | `BOOL` | Reset counter flag (default: FALSE) |
| `fbTimer` | `VAR` | `TON` | IEC On-Delay Timer (TON) |
| `fbRunDuration` | `VAR` | `TIME` | Timer run duration (default: T#4S) |
| `fbCounter` | `VAR` | `CTU` | IEC Up-Counter (CTU) |
| `nTargetedBatch` | `VAR` | `UINT` | Targeted batch setpoint (default: 4) |
| `nCurrentCycle` | `VAR` | `UINT` | Current cycle count (default: 0) |

## Logic & Commissioning Breakdown

The Structured Text code implements a simple batch counting system. When the start button (bStartButton) is pressed and the stop button (bStopButton) is not, the system runs for 4 seconds (fbRunDuration). During this time, a counter (fbCounter) increments until it reaches the target batch count (nTargetedBatch). Upon completion, the system stops, and the batch complete flag (bBatchComplete) is set. If the stop button is pressed, the system resets the counter and stops running.
