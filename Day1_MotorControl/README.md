# Day1_MotorControl

- **Platform:** Beckhoff TwinCAT 3 (IEC 61131-3 Structured Text)
- **Target Module / Concept:** TwinCAT 3 Structured Text & Commissioning Practice
- **Readable ST Source:** [MAIN.st](./MAIN.st)
- **TwinCAT POU File:** `Day1_MotorControl/Day1_MotorControl/PLC_Day1/POUs/MAIN.TcPOU`

## IEC 61131-3 I/O & Variable Table

| Variable Name | Scope | IEC Type | Role / Description |
|---|---|---|---|
| `bStartButton` | `VAR` | `BOOL` | Start button input (default: FALSE) |
| `bStopButton` | `VAR` | `BOOL` | Stop button input (default: FALSE) |
| `bMotorRunning` | `VAR` | `BOOL` | Motor running status flag (default: FALSE) |

## Logic & Commissioning Breakdown

The Structured Text code in the `MAIN` program controls a motor's start and stop based on button inputs. If the `bStartButton` is pressed and the `bStopButton` is not, the motor (`bMotorRunning`) starts. Conversely, pressing the `bStopButton` stops the motor. This logic ensures the motor can be controlled with simple on/off commands.
