# FPGA Pedestrian Crossing Controller

## Overview
This project implements a **Finite State Machine (FSM)** in Verilog to control a traffic light system for a pedestrian crossing. The design prioritizes safety logic and includes an "Idle/Standby" mode with blinking yellow lights when no traffic is detected.

The system was designed for FPGA implementation and verified via **Active-HDL** simulation.

## Key Features
* **Moore Machine Architecture:** Ensures stable output generation based on current states.
* **Bit-wise Timing Prescaling:** Uses bit-slicing logic (`counter[n]`) for efficient resource usage without complex comparators.
* **Safety Interlocks:** Implements an "All-Red" safety buffer (`PED_WAIT`) before switching rights-of-way.
* **Standby Mode:** Defaults to a blinking yellow state when the intersection is inactive, reducing power and improving traffic flow.

## State Machine Logic
The controller utilizes a 4-state logic flow:

1.  **IDLE (00):** Default state. Car lights blink Yellow. System waits for `RDetect` (Car Sensor) or `PButton` (Pedestrian).
2.  **CAR_GREEN (01):** Triggered by `RDetect`. Cars receive Green light for a fixed duration.
3.  **PED_WAIT (10):** Triggered by `PButton`. Acts as a safety buffer (All-Red) to clear the intersection.
4.  **PED_GREEN (11):** Pedestrians receive Green light. Cars remain Red.

## Verification
The design includes a testbench (`mytestbenchmodule.v`) that simulates:
1.  System Reset.
2.  Pedestrian button press handling.
3.  Car sensor detection.
4.  Timing/Counter overflows.

![Simulation Waveform](simulation_waveform.png)

## Technologies
* **Language:** Verilog (IEEE 1364)
* **Simulation:** Active-HDL