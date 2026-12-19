# Day 2 with timer

- **Platform:** Beckhoff TwinCAT 3 (IEC 61131-3 Structured Text)
- **Target Module / Concept:** TwinCAT 3 Structured Text & Commissioning Practice
- **Readable ST Source:** [MAIN.st](./MAIN.st)
- **TwinCAT POU File:** `Day 2 with timer/Day 2 with timer/Untitled1/POUs/MAIN.TcPOU`

## IEC 61131-3 I/O & Variable Table

| Variable Name | Scope | IEC Type | Role / Description |
|---|---|---|---|
| `bStartButton` | `VAR` | `BOOL` | Start button input (default: FALSE) |
| `bStopButton` | `VAR` | `BOOL` | Stop button input (default: FALSE) |
| `bSystemRunning` | `VAR` | `BOOL` | System running status flag (default: FALSE) |
| `bMotorRunning` | `VAR` | `BOOL` | Motor running status flag (default: FALSE) |
| `fbStartTimer` | `VAR` | `TON` | IEC On-Delay Timer (TON) |
| `tStartUpDelay` | `VAR` | `TIME` | Start up delay preset duration (default: T#5S) |

## Logic & Commissioning Breakdown

The Structured Text code in this program initializes variables for start and stop buttons, system and motor running statuses. It uses a timer (fbStartTimer) to delay the motor start after the system is started. When the start button is pressed and the stop button is not, the system runs. If the stop button is pressed, the system and motor stop. The timer ensures the motor only starts after a 5-second delay once the system is running.
