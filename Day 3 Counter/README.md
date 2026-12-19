# Day 3 Counter

- **Platform:** Beckhoff TwinCAT 3 (IEC 61131-3 Structured Text)
- **Target Module / Concept:** TwinCAT 3 Structured Text & Commissioning Practice
- **Readable ST Source:** [MAIN.st](./MAIN.st)
- **TwinCAT POU File:** `Day 3 Counter/Day 3 Counter/Day 3/POUs/MAIN.TcPOU`

## IEC 61131-3 I/O & Variable Table

| Variable Name | Scope | IEC Type | Role / Description |
|---|---|---|---|
| `bStartButton` | `VAR` | `BOOL` | Digital var signal / flag |
| `bStopButton` | `VAR` | `BOOL` | Digital var signal / flag |
| `bSystemRunning` | `VAR` | `BOOL` | Digital var signal / flag |
| `bBatchComplete` | `VAR` | `BOOL` | Digital var signal / flag |
| `bResetCounter` | `VAR` | `BOOL` | Digital var signal / flag |
| `fbTimer` | `VAR` | `TON` | IEC On-Delay Timer function block |
| `fbRunDuration` | `VAR` | `TIME` | Timer preset or elapsed duration |
| `fbCounter` | `VAR` | `CTU` | IEC Up-Counter function block |
| `nTargetedBatch` | `VAR` | `UINT` | Integer counter / numeric value |
| `nCurrentCycle` | `VAR` | `UINT` | Integer counter / numeric value |

## Logic & Commissioning Breakdown

The code implements a batch counter logic where `bStartButton` and `bStopButton` control the system's running state. The `fbTimer` ensures the system runs for 4 seconds, and `fbCounter` increments the cycle count until it reaches the target batch number, `nTargetedBatch`. When the batch is complete, `bBatchComplete` signals the end, and `bSystemRunning` is reset.
