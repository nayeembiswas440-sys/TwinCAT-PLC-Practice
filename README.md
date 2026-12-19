# TwinCAT 3 PLC Practice & Commissioning Portfolio

Structured IEC 61131-3 (Beckhoff TwinCAT 3) practice projects by **Md. Nayeem Biswas**.

## Indexed POUs (3 files found)

| Project Folder | POU File | Status |
|---|---|---|
| `Day 2 with timer` | `Day 2 with timer/Day 2 with timer/Untitled1/POUs/MAIN.TcPOU` | Documented |
| `Day 3 Counter` | `Day 3 Counter/Day 3 Counter/Day 3/POUs/MAIN.TcPOU` | Documented |
| `Day1_MotorControl` | `Day1_MotorControl/Day1_MotorControl/PLC_Day1/POUs/MAIN.TcPOU` | Documented |

## Engineering Summaries

### Day 2 with timer — `Day 2 with timer/Day 2 with timer/Untitled1/POUs/MAIN.TcPOU`

| IEC Type | Variable Name | Role |
| --- | --- | --- |
| BOOL | `bStartButton` | Input (Start Button) |
| BOOL | `bStopButton` | Input (Stop Button) |
| BOOL | `bSystemRunning` | Output (System Running Status) |
| BOOL | `bMotorRunning` | Output (Motor Running Status) |
| TON | `fbStartTimer` | Timer Output (Start Timer) |
| TIME | `tStartUpDelay` | Timer Delay (Start Up Delay) |


The program `MAIN` manages the state of a system and a motor based on button inputs and a timer. When the start button is pressed and the stop button is not, the system starts running. If the stop button is pressed, the system and motor stop. A timer (`fbStartTimer`) is used to delay the motor start-up by 5 seconds after the system starts. Once the timer expires, the motor starts running.

### Day 3 Counter — `Day 3 Counter/Day 3 Counter/Day 3/POUs/MAIN.TcPOU`

| **Variable** | **Type** | **Role** |
| --- | --- | --- |
| `bStartButton` | `BOOL` | Input Start Button |
| `bStopButton` | `BOOL` | Input Stop Button |
| `bSystemRunning` | `BOOL` | System Running Flag |
| `bBatchComplete` | `BOOL` | Batch Complete Flag |
| `bResetCounter` | `BOOL` | Reset Counter Flag |
| `fbTimer` | `TON` | Timer for Run Duration |
| `fbRunDuration` | `TIME` | Duration of Run (4 seconds) |
| `fbCounter` | `CTU` | Counter for Batch Completion |
| `nTargetedBatch` | `UINT` | Target Batch Number (4) |
| `nCurrentCycle` | `UINT` | Current Cycle Number |


The provided Structured Text (ST) logic manages a simple batch processing system. When the start button is pressed and the stop button is not, the system begins running, and the counter is reset. If the stop button is pressed, the system stops, and the counter is reset. The timer runs for 4 seconds, and the counter increments until it reaches the target batch number. Once the target batch is completed, the system stops, and the batch complete flag is set.

### Day1_MotorControl — `Day1_MotorControl/Day1_MotorControl/PLC_Day1/POUs/MAIN.TcPOU`

| Variable Name | Type | Role | 
| --- | --- | --- | 
| `bStartButton` | BOOL | Input (Start Button) | 
| `bStopButton` | BOOL | Input (Stop Button) | 
| `bMotorRunning` | BOOL | Output (Motor Running Status) |

The logic in the `MAIN` program is straightforward and handles the state of the motor based on the start and stop button inputs. When the start button (`bStartButton`) is pressed and the stop button (`bStopButton`) is not pressed, the motor running state (`bMotorRunning`) is set to `TRUE`. Conversely, if the stop button is pressed, the motor running state is set to `FALSE`. This simple state machine ensures the motor can only run when the start button is pressed and the stop button is not pressed.
